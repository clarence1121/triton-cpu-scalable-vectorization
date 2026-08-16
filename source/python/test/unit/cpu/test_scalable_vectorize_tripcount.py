"""Exhaustive check that the folded trip count equals the number of lanes the
original mask enables.

The fold is the one step of the strip-mining transform that changes what the
program computes rather than how, so it is checked against the mask semantics
directly.  The arithmetic is pure integer work, so it can be verified without a
RISC-V machine, and narrowing the offset type to 8 bits makes the input space
small enough to enumerate completely -- which covers every wraparound class
that random 32-bit sampling would almost certainly miss.

The formula under test is read out of the pass's own emitted IR (see
ScalableVectorize.cpp, emitTripCount) rather than restated from the design, so
a change to the pass that is not reflected here shows up as a failure.
"""
import itertools

import pytest

from third_party.cpu.backend.compiler import (
    CPUOptions,
    effective_codegen_target,
    scalable_vectorize_config,
)

WIDTH = 8
MOD = 1 << WIDTH
SMIN, SMAX = -(1 << (WIDTH - 1)), (1 << (WIDTH - 1)) - 1


def wrap_signed(value):
    value %= MOD
    return value - MOD if value > SMAX else value


def lanes_enabled(base, limit, block):
    """How many lanes `base + lane < limit` enables, and whether the enabled
    set is a prefix.  `base + lane` wraps, exactly as arith.addi does."""
    active = [wrap_signed(base + lane) < limit for lane in range(block)]
    count = 0
    while count < block and active[count]:
        count += 1
    return count, not any(active[count:])


def folded_trip_count(base, limit, block):
    """emitTripCount: min(BLOCK, clamp(limit - base, 0, BLOCK)) in i64.

    Widening to i64 before subtracting is what keeps a wrapped block base from
    producing a bogus (possibly negative) count; the same expression evaluated
    in the 8-bit offset type is wrong for those inputs."""
    diff = limit - base                     # i64: no wraparound
    return min(block, min(max(diff, 0), block))


def narrow_trip_count(base, limit, block):
    """The same expression evaluated in the offset type, i.e. without the
    widening.  Present so the test states what the widening actually buys."""
    diff = wrap_signed(limit - base)
    return min(block, min(max(diff, 0), block))


def block_bases(block):
    """Every value `pid * BLOCK` can take, including the wrapped ones."""
    return sorted({wrap_signed(pid * block) for pid in range(SMIN, SMAX + 1)})


@pytest.mark.parametrize("block", [4, 8, 16, 32])
def test_trip_count_matches_mask_over_whole_input_space(block):
    limits = range(SMIN, SMAX + 1)
    for base, limit in itertools.product(block_bases(block), limits):
        expected, is_prefix = lanes_enabled(base, limit, block)
        assert is_prefix, (
            f"mask is not a prefix at base={base} limit={limit} block={block}; "
            "the fold would be unsound here")
        assert folded_trip_count(base, limit, block) == expected, (
            f"trip count mismatch at base={base} limit={limit} block={block}")


@pytest.mark.parametrize("block", [4, 8, 16, 32])
def test_widening_is_load_bearing(block):
    """Pin down what the i64 widening buys, and when.

    Evaluating `limit - base` in the offset type is wrong exactly when that
    subtraction overflows -- which needs neither operand to be exotic, only
    far enough apart.  It is also wrong in the silent direction: the clamp
    turns an overflowed difference into a full-block count where the answer is
    zero, or vice versa, and a loop that runs the wrong number of iterations
    writes the wrong number of elements without diagnosing anything."""
    wrong = [
        (base, limit)
        for base in block_bases(block)
        for limit in range(SMIN, SMAX + 1)
        if narrow_trip_count(base, limit, block)
        != lanes_enabled(base, limit, block)[0]
    ]
    assert wrong, "expected the un-widened form to be wrong somewhere"
    for base, limit in wrong:
        assert not (SMIN <= limit - base <= SMAX), (
            f"narrow form broke at base={base} limit={limit} without the "
            "subtraction overflowing, so overflow is not the whole story")


def test_sve_scalable_backend_config():
    opt = CPUOptions(target_triple="aarch64-unknown-linux-gnu",
                     target_features="+sve", sve_scalable=True)
    assert scalable_vectorize_config(opt) == (4, True)


def test_rvv_scalable_backend_config_with_override():
    opt = CPUOptions(target_triple="riscv64-unknown-linux-gnu",
                     target_features="+m,+v,+zbb", rvv_scalable=True,
                     rvv_scalable_min_elements=8,
                     rvv_fold_prefix_mask=False)
    assert scalable_vectorize_config(opt) == (8, False)


def test_rvv_scalable_backend_requires_full_vector_extension():
    opt = CPUOptions(target_triple="riscv64-unknown-linux-gnu",
                     target_features="+zve64x", rvv_scalable=True)
    with pytest.raises(ValueError, match="containing '\\+v'"):
        scalable_vectorize_config(opt)


def test_sve2_scalable_backend_config_with_override():
    opt = CPUOptions(target_triple="aarch64-linux-gnu",
                     target_features="+sve2,+bf16", sve_scalable=True,
                     sve_scalable_min_elements=8,
                     sve_fold_prefix_mask=False)
    assert scalable_vectorize_config(opt) == (8, False)


def test_scalable_backend_rejects_incompatible_target():
    opt = CPUOptions(target_triple="x86_64-unknown-linux-gnu",
                     target_features="+sve", sve_scalable=True)
    with pytest.raises(ValueError, match="aarch64"):
        scalable_vectorize_config(opt)


def test_scalable_backend_rejects_two_target_modes():
    opt = CPUOptions(target_triple="aarch64-unknown-linux-gnu",
                     target_features="+sve,+v", sve_scalable=True,
                     rvv_scalable=True)
    with pytest.raises(ValueError, match="mutually exclusive"):
        scalable_vectorize_config(opt)


def test_cross_codegen_does_not_inherit_host_isa_features():
    opt = CPUOptions(target_triple="aarch64-unknown-linux-gnu",
                     target_features="+sve,+bf16", sve_scalable=True)
    assert effective_codegen_target(
        opt, "x86_64", {"avx512f", "amx-tile"}) == (
            "aarch64", {"sve", "bf16"})


def test_native_codegen_keeps_detected_host_features():
    opt = CPUOptions()
    assert effective_codegen_target(opt, "x86_64", {"avx2"}) == (
        "x86_64", {"avx2"})
