#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 21:45:43
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

using Test
using KernelAbstractions
using oneAPI
using Pkg
Pkg.activate(joinpath(@__DIR__, ".."))
using NymphsRoughAtmosphere

@testset "atmosphere on device" begin
    @kernel function ker!(data)
        idx::Int = @index(Global)
        @inbounds h = Height(data[idx, 1])
        @inbounds data[idx, 2] = val(pressure(h) * 2)
    end

    data_cpu = rand(Float32, 3, 2);
    data_gpu = oneArray(data_cpu);

    ker!(oneAPIBackend(), 3)(data_gpu, ndrange=(3,))
    KernelAbstractions.synchronize(oneAPIBackend())

    data_cpu[:, 2] .= pressure.(data_cpu[:, 1]) .* 2
    @test sum(Array(data_gpu) .- data_cpu) < 1e-6
end
