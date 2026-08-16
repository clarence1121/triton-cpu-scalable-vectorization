import triton
import triton.language as tl


@triton.jit
def masked_add_kernel(x, y, out, n, BLOCK: tl.constexpr):
    pid = tl.program_id(0)
    offsets = pid * BLOCK + tl.arange(0, BLOCK)
    mask = offsets < n
    a = tl.load(x + offsets, mask=mask, other=0.0)
    b = tl.load(y + offsets, mask=mask, other=0.0)
    tl.store(out + offsets, a + b, mask=mask)


def test_masked_add_kernel_source_is_real_triton():
    """Keep the compiler regression's TTIR source tied to a real kernel."""
    assert masked_add_kernel.arg_names == ["x", "y", "out", "n", "BLOCK"]
