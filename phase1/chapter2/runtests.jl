using Test
include("exercises.jl")

@testset "Chapter 2 setup" begin
    @test Chapter2Exercises.setup_check() == :ready
end
