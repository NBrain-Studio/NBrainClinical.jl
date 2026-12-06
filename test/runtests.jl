using Test
using NBrainClinical

@testset "NBrainClinical.jl" begin
    sna = angle_vertex_deg((100.0, 100.0), (170.0, 95.0), (178.0, 155.0))
    @test 75.0 < sna < 100.0
    @test isapprox(compute_auroc([0, 0, 1, 1], [0.1, 0.3, 0.8, 0.95]), 1.0; atol=1e-9)
    @test brier_score([0, 1], [0.1, 0.9]) < 0.02
    @test validate_emirates_id("784-1998-1234567-8") == true
    @test validate_emirates_id("784-1998-1234567-0") == false
end
