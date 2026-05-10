module SICPWithJulia

export approx_equal

"""
    approx_equal(a, b; atol=1e-8, rtol=1e-8)

Small helper for numerical experiments. This is intentionally minimal; most
SICP exercises should define the abstractions they need in the chapter files.
"""
approx_equal(a, b; atol=1e-8, rtol=1e-8) = isapprox(a, b; atol=atol, rtol=rtol)

end # module
