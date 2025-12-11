#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 13:33:47
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl locate a rough model of atmosphere.
  @ description: /
 =#

export BelowSeaLevel
export Trosphere
export Tropopause
export Stratosphere
export AboveStratopause

export locate

abstract type AbstractAltitude end

struct BelowSeaLevel <: AbstractAltitude end
struct Trosphere <: AbstractAltitude end
struct Tropopause <: AbstractAltitude end
struct Stratosphere <: AbstractAltitude end
struct AboveStratopause <: AbstractAltitude end

@inline function locate(::BelowSeaLevel, h::Real)::Bool
    return h <= 0
end

@inline function locate(::Trosphere, h::Real)::Bool
    return 0 < h <= kH1
end

@inline function locate(::Tropopause, h::Real)::Bool
    return kH1 < h <= kH2
end

@inline function locate(::Stratosphere, h::Real)::Bool
    return kH2 < h <= kH3
end

@inline function locate(::AboveStratopause, h::Real)::Bool
    return h > kH3
end

@inline function locate(alt::AbstractAltitude, h::Height{T})::Bool where {T<:AbstractFloat}
    return locate(alt, val(h))
end

@inline function locate(h::Real)::AbstractAltitude
    if locate(BelowSeaLevel(), h)
        return BelowSeaLevel()
    elseif locate(Trosphere(), h)
        return Trosphere()
    elseif locate(Tropopause(), h)
        return Tropopause()
    elseif locate(Stratosphere(), h)
        return Stratosphere()
    else
        return AboveStratopause()
    end
end

@inline function locate(h::Height{T})::AbstractAltitude where {T<:AbstractFloat}
    return locate(val(h))
end
