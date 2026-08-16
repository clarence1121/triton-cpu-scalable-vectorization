#!/usr/bin/env python3
"""Reproduce and standardize RVV or SVE scalable-vector benchmark evidence.

All variants start from the same TTIR template and the same source tree.  The
only variant-level difference is whether ScalableVectorize runs and whether it
folds prefix masks.  Generated files are evidence, not inputs: every number in
summary.csv and summary.md is derived from the emitted assembly.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import shlex
import subprocess
import sys
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent

DEFAULT_TRITON_OPT = ROOT.parent / "triton-cpu-build-rvv-standard/bin/triton-opt"
DEFAULT_MLIR_TRANSLATE = (
    ROOT.parent / ".triton/llvm/llvm-62b7cf96-ubuntu-x64-2/bin/mlir-translate"
)
DEFAULT_LLVM_BIN = ROOT.parent / "llvm-upstream-build/bin"

MCA_ITERATIONS = 100
MIN_ELEMENTS = 4


@dataclass(frozen=True)
class TargetConfig:
    name: str
    title: str
    triple: str
    features: str
    mca_triple: str
    mca_cpu: str
    vscale_bits: int
    normalization_bits: int
    vlen_features: tuple[str, ...] = ()
    variants: tuple[str, ...] = ("upstream", "strip_only", "folded")

    @property
    def f32_lanes_per_strip(self) -> int:
        return MIN_ELEMENTS * (self.normalization_bits // self.vscale_bits)


TARGETS = {
    "rvv": TargetConfig(
        name="rvv", title="RVV", triple="riscv64-unknown-linux-gnu",
        features="+m,+v,+zbb", mca_triple="riscv64",
        mca_cpu="sifive-p670", vscale_bits=64, normalization_bits=128,
        vlen_features=("zvl128b", "zvl256b", "zvl512b", "zvl1024b"),
    ),
    "sve": TargetConfig(
        name="sve", title="Arm SVE", triple="aarch64-unknown-linux-gnu",
        features="+sve", mca_triple="aarch64", mca_cpu="neoverse-v1",
        vscale_bits=128, normalization_bits=256,
        variants=("strip_only", "folded"),
    ),
}


@dataclass(frozen=True)
class Case:
    name: str
    template: str
    substitutions: dict[str, int]
    function: str
    logical_elements: int
    upstream_loops: dict[int, int]
    strip_only_loops: dict[int, int]
    folded_loops: dict[int, int]
    unit: str = "block"


def make_cases(f32_lanes_per_strip: int) -> tuple[Case, ...]:
    return (
        Case("masked_add_b64", "masked_add.mlir", {"BLOCK": 64}, "masked_add", 64,
             {}, {1: 64 // f32_lanes_per_strip}, {1: 64 // f32_lanes_per_strip}),
        Case("masked_add_b128", "masked_add.mlir", {"BLOCK": 128}, "masked_add", 128,
             {}, {1: 128 // f32_lanes_per_strip}, {1: 128 // f32_lanes_per_strip}),
        Case("masked_add_b256", "masked_add.mlir", {"BLOCK": 256}, "masked_add", 256,
             {}, {1: 256 // f32_lanes_per_strip}, {1: 256 // f32_lanes_per_strip}),
        Case("masked_add_b1024", "masked_add.mlir", {"BLOCK": 1024}, "masked_add", 1024,
             {}, {1: 1024 // f32_lanes_per_strip}, {1: 1024 // f32_lanes_per_strip}),
        Case("saxpy_b256", "saxpy.mlir", {"BLOCK": 256}, "saxpy", 256,
             {}, {1: 256 // f32_lanes_per_strip}, {1: 256 // f32_lanes_per_strip}),
        Case("sum_b256", "sum.mlir", {"BLOCK": 256}, "sum_to_scalar", 256,
             {}, {1: 256 // f32_lanes_per_strip}, {1: 256 // f32_lanes_per_strip}),
        # One kernel K iteration over the complete block, matching the original
        # benchmark's declared unit.  The strip loop is outside the K loop after
        # interchange, so depth 1 runs once per strip and depth 2 once per K.
        Case("streaming_b256_k1", "streaming.mlir", {"BLOCK": 256}, "streaming", 256,
             {1: 1}, {1: 256 // f32_lanes_per_strip, 2: 1},
             {1: 256 // f32_lanes_per_strip, 2: 1}, "block-k-iteration"),
        # This is the full 8x256 block. With folding off LLVM fully unrolls the
        # constant eight-row loop, leaving eight depth-1 strip loops. With folding
        # on the row bound is dynamic, so depth 1 is rows and depth 2 is strips.
        Case("add2d_8x256", "add2d.mlir", {"ROWS": 8, "COLS": 256}, "add2d", 8 * 256,
             {}, {1: 256 // f32_lanes_per_strip},
             {1: 8, 2: 256 // f32_lanes_per_strip}),
    )


CASES = make_cases(TARGETS["rvv"].f32_lanes_per_strip)

COMMON_TTCIR = (
    "--triton-cpu-scalarize=skip-gather-scatter=true",
    "--triton-cpu-convert-memory-ops=use-gather-scatter=true",
    "--triton-cpu-convert-ptr-ops",
    "--triton-cpu-convert-elementwise-ops",
    "--triton-cpu-convert-elem-manip-ops",
    "--triton-cpu-convert-dot-op",
    "--triton-cpu-convert-histogram-op",
    "--triton-cpu-convert-reduction=use-reduction-op=true",
    "--triton-cpu-convert-scan",
    "--triton-cpu-convert-control-flow-op",
    "--triton-cpu-convert-atomic-ops",
    "--triton-cpu-convert-debug-ops",
    "--cse",
    "--symbol-dce",
    "--canonicalize",
)

LOWER_TO_LLVM = (
    "--expand-strided-metadata",
    "--lower-affine",
    "--convert-scf-to-cf",
    "--convert-index-to-llvm",
    "--triton-cpu-func-op-to-llvm",
    "--triton-cpu-get-program-id-op-to-llvm",
    "--triton-cpu-memory-op-to-llvm",
    "--convert-math-to-llvm",
    "--convert-math-to-libm",
    "--convert-vector-to-llvm",
    "--finalize-memref-to-llvm",
    "--reconcile-unrealized-casts",
    "--convert-arith-to-llvm",
    "--convert-func-to-llvm",
    "--convert-ub-to-llvm",
    "--canonicalize",
    "--cse",
    "--symbol-dce",
)

LABEL_RE = re.compile(r"^([.$A-Za-z_][\w.$]*):")
INSTRUCTION_RE = re.compile(r"^\s+([A-Za-z][\w.]*)\s*(.*)$")
DEPTH_RE = re.compile(r"Loop Header: Depth=(\d+)")
CONDITIONAL_BRANCHES = {
    "beq", "bne", "blt", "bge", "bltu", "bgeu", "beqz", "bnez", "blez",
    "bgez", "bltz", "bgtz", "ble", "bgt", "bleu", "bgtu",
    "b.eq", "b.ne", "b.lt", "b.le", "b.gt", "b.ge", "b.lo", "b.ls",
    "b.hi", "b.hs", "b.mi", "b.pl", "b.vs", "b.vc", "cbz", "cbnz",
    "tbz", "tbnz",
}
UNCONDITIONAL_BRANCHES = {"j", "jr", "b", "br"}


def run(command: list[str], *, stdin: str | None = None) -> subprocess.CompletedProcess[str]:
    result = subprocess.run(command, input=stdin, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE)
    if result.returncode:
        quoted = " ".join(shlex.quote(part) for part in command)
        raise RuntimeError(
            f"command failed ({result.returncode}): {quoted}\n"
            f"stdout:\n{result.stdout}\nstderr:\n{result.stderr}"
        )
    return result


def sha256(data: str | bytes) -> str:
    if isinstance(data, str):
        data = data.encode()
    return hashlib.sha256(data).hexdigest()


def file_sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def files_sha256(paths: list[Path]) -> str:
    """Hash both names and contents of an ordered, repository-relative set."""
    digest = hashlib.sha256()
    for path in sorted(paths):
        digest.update(str(path.relative_to(ROOT)).encode())
        digest.update(b"\0")
        digest.update(path.read_bytes())
        digest.update(b"\0")
    return digest.hexdigest()


def render(case: Case) -> str:
    text = (HERE / "templates" / case.template).read_text()
    for key, value in case.substitutions.items():
        text = text.replace(f"@{key}@", str(value))
    unresolved = re.findall(r"@[A-Z_]+@", text)
    if unresolved:
        raise ValueError(f"unresolved template values in {case.name}: {unresolved}")
    return text


def variant_pipeline(variant: str) -> tuple[str, ...]:
    if variant == "upstream":
        return COMMON_TTCIR + LOWER_TO_LLVM
    scalable = "--triton-cpu-scalable-vectorize=min-elements=4"
    if variant == "strip_only":
        scalable += " fold-prefix-mask=false"
    return (scalable, "--canonicalize") + LOWER_TO_LLVM


def tool_version(path: Path) -> str:
    result = run([str(path), "--version"])
    return (result.stdout or result.stderr).strip()


def git_value(*args: str) -> str:
    return run(["git", "-C", str(ROOT), *args]).stdout.strip()


def function_lines(assembly: str, function: str) -> list[str]:
    lines = assembly.splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith(f"{function}:")), None)
    if start is None:
        raise ValueError(f"function {function!r} not found in assembly")
    end = next((i for i in range(start + 1, len(lines))
                if lines[i].startswith(".Lfunc_end")), None)
    if end is None:
        raise ValueError(f"end of function {function!r} not found")
    return lines[start:end]


def instruction(line: str) -> tuple[str, str] | None:
    match = INSTRUCTION_RE.match(line)
    if not match or match.group(1).startswith("."):
        return None
    operands = match.group(2).split("//", 1)[0]
    # RISC-V uses `# comment`, whereas AArch64 uses `#imm`.  Only the former
    # has whitespace on both sides of the marker.
    operands = re.split(r"\s+#\s+", operands, maxsplit=1)[0]
    return match.group(1), operands.strip()


def parse_function(lines: list[str]) -> tuple[list[tuple[str, str, str]], dict[str, int], dict[str, int]]:
    items: list[tuple[str, str, str]] = []
    labels: dict[str, int] = {}
    loop_depths: dict[str, int] = {}
    current_label: str | None = None
    for line in lines:
        label_match = LABEL_RE.match(line)
        if label_match:
            label = label_match.group(1)
            labels[label] = len(items)
            current_label = label
            depth_match = DEPTH_RE.search(line)
            if depth_match:
                loop_depths[label] = int(depth_match.group(1))
            continue
        depth_match = DEPTH_RE.search(line)
        if depth_match and current_label:
            loop_depths[current_label] = int(depth_match.group(1))
            continue
        parsed = instruction(line)
        if parsed:
            items.append((parsed[0], parsed[1], line))
            current_label = None
    return items, labels, loop_depths


def branch_target(operands: str) -> str | None:
    if not operands:
        return None
    target = operands.rsplit(",", 1)[-1].strip()
    return target if LABEL_RE.match(target + ":") else None


def dynamic_trace(
    lines: list[str], loop_counts_by_depth: dict[int, int]
) -> tuple[list[str], list[str], dict[str, int]]:
    items, labels, loop_depths = parse_function(lines)
    loop_counts = {label: loop_counts_by_depth[depth]
                   for label, depth in loop_depths.items()
                   if depth in loop_counts_by_depth}
    missing_depths = set(loop_counts_by_depth) - set(loop_depths.values())
    if missing_depths:
        raise ValueError(f"assembly lacks loop depths required by manifest: {sorted(missing_depths)}")

    pc = 0
    visits: dict[str, int] = {label: 0 for label in loop_counts}
    emitted: list[str] = []
    emitted_source: list[str] = []
    steps = 0
    while 0 <= pc < len(items):
        steps += 1
        if steps > 2_000_000:
            raise RuntimeError("dynamic trace exceeded safety limit")
        opcode, operands, source_line = items[pc]
        clean_operands = operands
        target = branch_target(operands)
        if opcode in CONDITIONAL_BRANCHES | UNCONDITIONAL_BRANCHES and target:
            clean_operands = operands.rsplit(",", 1)[0] + ", 0" if "," in operands else "0"
        emitted.append(f"\t{opcode}\t{clean_operands}".rstrip())
        emitted_source.append(source_line)
        if opcode == "ret":
            break
        if opcode in UNCONDITIONAL_BRANCHES and target in labels:
            pc = labels[target]
            continue
        # The benchmark trace represents a full logical block. AArch64 lowers
        # fixed-width masked accesses to bit tests of an all-ones lane mask;
        # therefore tbnz is taken and tbz falls through on this declared path.
        if opcode == "tbnz" and target in labels and labels[target] > pc:
            pc = labels[target]
            continue
        if opcode in CONDITIONAL_BRANCHES and target in labels and labels[target] <= pc:
            trip_count = loop_counts.get(target)
            if trip_count is None:
                # AArch64's fixed-width masked lowering contains backward CFG
                # edges after tail duplication that are not natural loops.
                # Only labels carrying LLVM's loop-depth annotation are
                # expanded; other control-flow edges stay on the declared
                # fallthrough hot path.
                pc += 1
                continue
            visits[target] += 1
            if visits[target] < trip_count:
                pc = labels[target]
                continue
            visits[target] = 0
        pc += 1
    return emitted, emitted_source, loop_counts


def spill_counts(lines: list[str]) -> dict[str, int]:
    result = {
        "stores": 0,
        "reloads": 0,
        "vector_stores": 0,
        "vector_reloads": 0,
    }
    for line in lines:
        is_store = "Spill" in line
        is_reload = "Reload" in line
        if not is_store and not is_reload:
            continue
        parsed = instruction(line)
        is_vector = bool(parsed and (
            parsed[0].startswith("v")
            or re.search(r"\b[zp]\d+\b", parsed[1])
        ))
        if is_store:
            result["stores"] += 1
            result["vector_stores"] += int(is_vector)
        if is_reload:
            result["reloads"] += 1
            result["vector_reloads"] += int(is_vector)
    return result


def loop_instruction_counts(lines: list[str]) -> dict[str, int]:
    items, labels, loop_depths = parse_function(lines)
    counts: dict[str, int] = {}
    for label, start in labels.items():
        if label not in loop_depths:
            continue
        end = next((i for i in range(start, len(items))
                    if items[i][0] in CONDITIONAL_BRANCHES | UNCONDITIONAL_BRANCHES
                    and branch_target(items[i][1]) == label), None)
        if end is not None:
            counts[f"depth_{loop_depths[label]}"] = end - start + 1
    return counts


def parse_mca(text: str) -> dict[str, float | int]:
    fields: dict[str, float | int] = {}
    patterns = {
        "iterations": (r"^Iterations:\s+(\d+)", int),
        "instructions": (r"^Instructions:\s+(\d+)", int),
        "total_cycles": (r"^Total Cycles:\s+(\d+)", int),
        "block_rthroughput": (r"^Block RThroughput:\s+([0-9.]+)", float),
    }
    for key, (pattern, conversion) in patterns.items():
        match = re.search(pattern, text, re.MULTILINE)
        if not match:
            raise ValueError(f"llvm-mca output is missing {key}")
        fields[key] = conversion(match.group(1))
    fields["cycles_per_iteration"] = round(
        int(fields["total_cycles"]) / int(fields["iterations"]), 4)
    return fields


def compile_case(case: Case, variant: str, case_dir: Path,
                 tools: dict[str, Path], target: TargetConfig) -> dict:
    source = render(case)
    source_path = case_dir / "input.mlir"
    lowered_path = case_dir / "lowered.mlir"
    llvm_path = case_dir / "unoptimized.ll"
    optimized_path = case_dir / "optimized.ll"
    asm_path = case_dir / "kernel.s"
    trace_path = case_dir / "mca-trace.s"
    mca_path = case_dir / "mca.txt"
    source_path.write_text(source)

    triton_command = [str(tools["triton_opt"]), str(source_path),
                      *variant_pipeline(variant), "-o", str(lowered_path)]
    run(triton_command)
    translate_command = [str(tools["mlir_translate"]), "--mlir-to-llvmir",
                         str(lowered_path), "-o", str(llvm_path)]
    run(translate_command)
    opt_command = [str(tools["opt"]), "-O3", "-S", f"-mtriple={target.triple}",
                   f"-mattr={target.features}", str(llvm_path), "-o", str(optimized_path)]
    run(opt_command)
    llc_command = [str(tools["llc"]), "-O3", f"-mtriple={target.triple}",
                   f"-mattr={target.features}", str(optimized_path), "-o", str(asm_path)]
    run(llc_command)

    assembly = asm_path.read_text()
    lines = function_lines(assembly, case.function)
    instructions = [parsed for line in lines if (parsed := instruction(line))]
    loop_counts = {
        "upstream": case.upstream_loops,
        "strip_only": case.strip_only_loops,
        "folded": case.folded_loops,
    }[variant]
    trace, trace_source, resolved_loops = dynamic_trace(lines, loop_counts)
    trace_path.write_text("\n".join(trace) + "\n")
    mca_command = [str(tools["llvm_mca"]), f"-mtriple={target.mca_triple}",
                   f"-mcpu={target.mca_cpu}", f"--iterations={MCA_ITERATIONS}", str(trace_path)]
    mca_result = run(mca_command)
    mca_path.write_text(mca_result.stdout + mca_result.stderr)
    mca = parse_mca(mca_result.stdout)

    static_spills = spill_counts(lines)
    dynamic_spills = spill_counts(trace_source)
    canonical_instructions = "\n".join(
        (opcode + " " + re.sub(r"\.LBB\d+_\d+", ".LBB", operands)).rstrip()
        for opcode, operands in instructions
    )
    result = {
        "case": case.name,
        "variant": variant,
        "function": case.function,
        "unit": case.unit,
        "logical_elements": case.logical_elements,
        "vlen_bits": target.normalization_bits,
        "lanes_per_strip": target.f32_lanes_per_strip,
        "loop_trip_counts": {f"depth_{depth}": count for depth, count in loop_counts.items()},
        "resolved_loop_labels": resolved_loops,
        "static_instructions": len(instructions),
        "loop_static_instructions": loop_instruction_counts(lines),
        "dynamic_trace_instructions": len(trace),
        "spill_stores": static_spills["stores"],
        "spill_reloads": static_spills["reloads"],
        "vector_spill_stores": static_spills["vector_stores"],
        "vector_spill_reloads": static_spills["vector_reloads"],
        "dynamic_spill_stores": dynamic_spills["stores"],
        "dynamic_spill_reloads": dynamic_spills["reloads"],
        "dynamic_vector_spill_stores": dynamic_spills["vector_stores"],
        "dynamic_vector_spill_reloads": dynamic_spills["vector_reloads"],
        "instruction_stream_sha256": sha256(canonical_instructions),
        "mca": mca,
        "commands": {
            "triton_opt": triton_command,
            "mlir_translate": translate_command,
            "opt": opt_command,
            "llc": llc_command,
            "llvm_mca": mca_command,
        },
        "artifacts": {
            "input": source_path.name,
            "lowered_mlir": lowered_path.name,
            "llvm_ir": llvm_path.name,
            "optimized_llvm_ir": optimized_path.name,
            "assembly": asm_path.name,
            "mca_trace": trace_path.name,
            "mca_output": mca_path.name,
        },
    }
    if (target.vlen_features and case.name == "masked_add_b1024"
            and variant in {"upstream", "folded"}):
        portability = {}
        for vlen_feature in target.vlen_features:
            vlen_asm = case_dir / f"kernel-{vlen_feature}.s"
            command = [
                str(tools["llc"]), "-O3", f"-mtriple={target.triple}",
                f"-mattr={target.features},+{vlen_feature}", str(optimized_path),
                "-o", str(vlen_asm),
            ]
            run(command)
            vlen_lines = function_lines(vlen_asm.read_text(), case.function)
            vlen_instructions = [parsed for line in vlen_lines
                                 if (parsed := instruction(line))]
            canonical = "\n".join(
                (opcode + " " + re.sub(r"\.LBB\d+_\d+", ".LBB", operands)).rstrip()
                for opcode, operands in vlen_instructions
            )
            portability[vlen_feature] = {
                "static_instructions": len(vlen_instructions),
                "instruction_stream_sha256": sha256(canonical),
                "assembly": vlen_asm.name,
                "command": command,
            }
        result["vlen_codegen"] = portability
    return result


def write_summary(output: Path, rows: list[dict], cases: tuple[Case, ...],
                  target: TargetConfig) -> None:
    columns = (
        "case", "variant", "unit", "logical_elements", "static_instructions",
        "dynamic_trace_instructions", "spill_stores", "spill_reloads",
        "vector_spill_stores", "vector_spill_reloads",
        "dynamic_vector_spill_stores", "dynamic_vector_spill_reloads",
        "mca_block_rthroughput", "mca_cycles_per_iteration",
    )
    with (output / "summary.csv").open("w", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=columns)
        writer.writeheader()
        for row in rows:
            writer.writerow({
                **{key: row[key] for key in columns if key in row},
                "mca_block_rthroughput": row["mca"]["block_rthroughput"],
                "mca_cycles_per_iteration": row["mca"]["cycles_per_iteration"],
            })

    by_case = {(row["case"], row["variant"]): row for row in rows}
    markdown = [
        f"# Standardized {target.title} scalable-vector results",
        "",
        f"Generated: {datetime.now(timezone.utc).isoformat()}",
        "",
        "`modeled cycles` is llvm-mca Block RThroughput for a dynamically expanded",
        "trace representing one complete logical unit. It is a model, not runtime.",
        "Spills and reloads are counted separately from LLVM's assembly comments.",
        "",
    ]
    has_upstream = "upstream" in target.variants
    if has_upstream:
        markdown.extend((
            "| case | upstream cycles | strip-only cycles | folded cycles | fold vs strip | folded vs upstream | upstream dynamic vector spills/reloads | folded dynamic vector spills/reloads |",
            "|---|---:|---:|---:|---:|---:|---:|---:|",
        ))
    else:
        markdown.extend((
            "| case | strip-only cycles | folded cycles | fold vs strip | folded dynamic vector spills/reloads |",
            "|---|---:|---:|---:|---:|",
        ))
    present_cases = [case for case in cases if (case.name, "strip_only") in by_case]
    for case in present_cases:
        strip = by_case[(case.name, "strip_only")]
        folded = by_case[(case.name, "folded")]
        strip_cycles = float(strip["mca"]["block_rthroughput"])
        fold_cycles = float(folded["mca"]["block_rthroughput"])
        if has_upstream:
            upstream = by_case[(case.name, "upstream")]
            up_cycles = float(upstream["mca"]["block_rthroughput"])
            markdown.append(
                f"| {case.name} | {up_cycles:.1f} | {strip_cycles:.1f} | {fold_cycles:.1f} | "
                f"{strip_cycles / fold_cycles:.2f}x | {up_cycles / fold_cycles:.2f}x | "
                f"{upstream['dynamic_vector_spill_stores']}/{upstream['dynamic_vector_spill_reloads']} | "
                f"{folded['dynamic_vector_spill_stores']}/{folded['dynamic_vector_spill_reloads']} |"
            )
        else:
            markdown.append(
                f"| {case.name} | {strip_cycles:.1f} | {fold_cycles:.1f} | "
                f"{strip_cycles / fold_cycles:.2f}x | "
                f"{folded['dynamic_vector_spill_stores']}/{folded['dynamic_vector_spill_reloads']} |"
            )
    markdown.extend((
        "",
        f"The 2-D case includes both eight row iterations and "
        f"{256 // target.f32_lanes_per_strip} column-strip",
        "iterations per row. This corrects the earlier normalization that counted",
        "only the column strips for the scalable variants.",
        "",
    ))
    if target.name == "sve":
        markdown.extend((
            "Fixed-width upstream is excluded from SVE modeled cycles because",
            "masked block accesses expand into a large per-lane control-flow graph",
            "whose hot path cannot be reconstructed reliably from branch shape.",
            "Strip-only versus folded is the controlled comparison: both sides",
            "have explicit natural loops and differ only in prefix-mask folding.",
            "",
        ))
    portability_rows = [row for row in rows if "vlen_codegen" in row]
    if portability_rows:
        markdown.extend((
            "## VLEN code-generation matrix (BLOCK=1024)",
            "",
            "Hashes cover canonical machine instructions only; ELF attributes and",
            "local basic-block numbers are excluded.",
            "",
            "| variant | zvl128b | zvl256b | zvl512b | zvl1024b | distinct streams |",
            "|---|---:|---:|---:|---:|---:|",
        ))
        for row in portability_rows:
            matrix = row["vlen_codegen"]
            counts = [matrix[feature]["static_instructions"]
                      for feature in target.vlen_features]
            hashes = {matrix[feature]["instruction_stream_sha256"]
                      for feature in target.vlen_features}
            markdown.append(
                f"| {row['variant']} | {counts[0]} | {counts[1]} | {counts[2]} | "
                f"{counts[3]} | {len(hashes)} |"
            )
        markdown.append("")
    (output / "summary.md").write_text("\n".join(markdown))


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--target", choices=TARGETS, default="rvv",
                        help="code-generation target (default: rvv)")
    parser.add_argument("--output", type=Path, required=True,
                        help="new output directory; it must not already exist")
    parser.add_argument("--triton-opt", type=Path, default=DEFAULT_TRITON_OPT)
    parser.add_argument("--mlir-translate", type=Path, default=DEFAULT_MLIR_TRANSLATE)
    parser.add_argument("--llvm-bin", type=Path, default=DEFAULT_LLVM_BIN)
    parser.add_argument("--case", action="append", choices=[case.name for case in CASES])
    args = parser.parse_args()
    if args.output.exists():
        parser.error(f"output directory already exists: {args.output}")
    args.output.mkdir(parents=True)

    tools = {
        "triton_opt": args.triton_opt.resolve(),
        "mlir_translate": args.mlir_translate.resolve(),
        "opt": (args.llvm_bin / "opt").resolve(),
        "llc": (args.llvm_bin / "llc").resolve(),
        "llvm_mca": (args.llvm_bin / "llvm-mca").resolve(),
    }
    missing = [str(path) for path in tools.values() if not path.is_file()]
    if missing:
        parser.error("missing tools: " + ", ".join(missing))

    target = TARGETS[args.target]
    cases = make_cases(target.f32_lanes_per_strip)
    selected = [case for case in cases if not args.case or case.name in args.case]
    benchmark_inputs = [Path(__file__).resolve()]
    benchmark_inputs.extend(
        HERE / "templates" / name for name in sorted({case.template for case in selected})
    )
    scalable_source = (
        ROOT / "third_party/cpu/lib/TritonToTritonCPU/ScalableVectorize.cpp"
    )
    metadata = {
        "schema_version": 2,
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "source": {
            "repository": str(ROOT),
            "commit": git_value("rev-parse", "HEAD"),
            "branch": git_value("branch", "--show-current"),
            "tracked_diff_sha256": sha256(git_value("diff", "--binary")),
            "scalable_vectorize_source_sha256": file_sha256(scalable_source),
            "benchmark_inputs_sha256": files_sha256(benchmark_inputs),
            "status": git_value("status", "--short"),
        },
        "configuration": {
            "target": target.name,
            "target_triple": target.triple,
            "target_features": target.features,
            "variants": target.variants,
            "mca_cpu": target.mca_cpu,
            "mca_iterations": MCA_ITERATIONS,
            "vlen_bits_for_dynamic_normalization": target.normalization_bits,
            "min_elements": MIN_ELEMENTS,
            "f32_lanes_per_strip": target.f32_lanes_per_strip,
        },
        "tools": {name: {"path": str(path), "version": tool_version(path),
                         "sha256": file_sha256(path)}
                  for name, path in tools.items()},
    }
    (args.output / "metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")

    rows = []
    for case in selected:
        for variant in target.variants:
            print(f"[{case.name}] {variant}", flush=True)
            case_dir = args.output / case.name / variant
            case_dir.mkdir(parents=True)
            row = compile_case(case, variant, case_dir, tools, target)
            (case_dir / "result.json").write_text(json.dumps(row, indent=2) + "\n")
            rows.append(row)
    (args.output / "results.json").write_text(json.dumps(rows, indent=2) + "\n")
    write_summary(args.output, rows, cases, target)
    print(args.output / "summary.md")
    return 0


if __name__ == "__main__":
    sys.exit(main())
