using Test
include("exercises.jl")

@testset "Chapter 3 setup" begin
    @test Chapter3Exercises.setup_check() == :ready
end
