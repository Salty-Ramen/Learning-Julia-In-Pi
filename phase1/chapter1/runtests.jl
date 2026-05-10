using Test
include("exercises.jl")

@testset "Chapter 1 setup" begin
    @test Chapter1Exercises.setup_check() == :ready
end
