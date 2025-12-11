#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 10:52:55
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: main file
 =#

module NymphsRoughAtmosphere

const Tf = Float32

include("Consts.jl")
include("PhysicalQuantity.jl")
include("Altitude.jl")

macro realize(var)
    return esc(:(Tr = promote_type(Tf, typeof($var)); $var = Tr($var)))
end

include("Temperature.jl")
include("Pressure.jl")
include("Density.jl")
include("SoundSpeed.jl")

end # module NymphsRoughAtmosphere
