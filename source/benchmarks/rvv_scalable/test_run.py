from benchmarks.rvv_scalable.run import dynamic_trace, spill_counts


def test_dynamic_trace_expands_nested_back_edges():
    assembly = """\
kernel:
  li a0, 0
.Louter: # =>This Loop Header: Depth=1
.Linner: # =>This Inner Loop Header: Depth=2
  addi a0, a0, 1
  bnez a0, .Linner
  addi a1, a1, 1
  bnez a1, .Louter
  ret
.Lfunc_end0:
""".splitlines()
    trace, _, loops = dynamic_trace(assembly[:-1], {1: 2, 2: 3})
    assert loops == {".Louter": 2, ".Linner": 3}
    assert sum(line.lstrip().startswith("addi\ta0") for line in trace) == 6
    assert sum(line.lstrip().startswith("addi\ta1") for line in trace) == 2
    assert trace[-1].strip() == "ret"


def test_dynamic_trace_follows_unconditional_forward_jump():
    assembly = """\
kernel:
  addi a0, a0, 1
  j .Ldone
  addi a0, a0, 99
.Ldone:
  ret
""".splitlines()
    trace, _, _ = dynamic_trace(assembly, {})
    assert not any("99" in line for line in trace)


def test_dynamic_trace_takes_full_mask_tbnz_path():
    assembly = """\
kernel:
  tbnz x0, #3, .Lhot
  add x1, x1, #99
  b .Ldone
.Lhot:
  add x2, x2, #1
.Ldone:
  ret
""".splitlines()
    trace, _, _ = dynamic_trace(assembly, {})
    assert not any("99" in line for line in trace)
    assert any("add\tx2, x2, #1" in line for line in trace)


def test_spills_distinguish_vector_register_pressure_from_scalar_saves():
    counts = spill_counts([
        "\tvs8r.v\tv8, (a0) # vscale x 64-byte Folded Spill",
        "\tvl8r.v\tv8, (a0) # vscale x 64-byte Folded Reload",
        "\tsd\ts0, 8(sp) # 8-byte Folded Spill",
        "\tld\ts0, 8(sp) # 8-byte Folded Reload",
    ])
    assert counts == {
        "stores": 2,
        "reloads": 2,
        "vector_stores": 1,
        "vector_reloads": 1,
    }
