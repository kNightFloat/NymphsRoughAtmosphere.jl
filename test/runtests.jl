#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 21:33:02
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

using Test

using NymphsRoughAtmosphere

@testset "atmosphere" begin
    @test temperature(Height(0)) |> val ≈ NymphsRoughAtmosphere.kT0
    @test temperature(Height(NymphsRoughAtmosphere.kH1)) |> val ≈ NymphsRoughAtmosphere.kT11
    @test temperature(Height(NymphsRoughAtmosphere.kH2)) |> val ≈ NymphsRoughAtmosphere.kT20

    @test pressure(Height(0)) |> val ≈ NymphsRoughAtmosphere.kP0
    @test pressure(Height(NymphsRoughAtmosphere.kH1)) |> val ≈ NymphsRoughAtmosphere.kP11
    @test pressure(Height(NymphsRoughAtmosphere.kH2)) |> val ≈ NymphsRoughAtmosphere.kP20

    @test density(Height(0)) |> val ≈ NymphsRoughAtmosphere.kRho0
    @test soundspeed(Height(0)) |> val ≈ NymphsRoughAtmosphere.kC0
end
