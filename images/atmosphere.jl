#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 21:26:32
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: draw
 =#

using CairoMakie
using NymphsRoughAtmosphere

hs = collect(LinRange(0, 20_000, 1001));
ts = NymphsRoughAtmosphere.temperature.(hs);
ps = NymphsRoughAtmosphere.pressure.(hs);
rhos = NymphsRoughAtmosphere.density.(hs);
chenyu = NymphsRoughAtmosphere.soundspeed.(hs);

fig = Figure(size = (800, 600))

ax1 = Axis(
    fig[1, 1],
    xlabel = "Temperature (K)",
    ylabel = "Altitude (m)",
    title = "Temperature - Altitude",
)
lines!(ax1, ts, hs, color = :red, linewidth = 3)

ax2 = Axis(
    fig[1, 2],
    xlabel = "Pressure (Pa)",
    ylabel = "Altitude (m)",
    title = "Pressure - Altitude",
)
lines!(ax2, ps, hs, color = :blue, linewidth = 3)

ax3 = Axis(
    fig[2, 1],
    xlabel = "Density (kg/m³)",
    ylabel = "Altitude (m)",
    title = "Density - Altitude",
)
lines!(ax3, rhos, hs, color = :lightblue, linewidth = 3)

ax4 = Axis(
    fig[2, 2],
    xlabel = "Sound Speed (m/s)",
    ylabel = "Altitude (m)",
    title = "Sound Speed - Altitude",
)
lines!(ax4, chenyu, hs, color = :orange, linewidth = 3)

save(joinpath(@__DIR__, "atmosphere.png"), fig)
