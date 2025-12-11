#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 14:16:16
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

export pressure

# * ===== Real ===== * #

@inline function pressure(::BelowSeaLevel, h::Real)
    @realize(h)
    return Tr(kP0)
end

@inline function pressure(::Trosphere, h::Real)
    @realize(h)
    return Tr(kP0) * (temperature(Trosphere(), Tr(h)) / Tr(kT0)) ^ Tr(kDecend1)
end

@inline function pressure(::Tropopause, h::Real)
    @realize(h)
    return Tr(kP11) * exp(- Tr(kG0) * (Tr(h) - Tr(kH1)) / (Tr(kR) * Tr(kT11)))
end

@inline function pressure(::Stratosphere, h::Real)
    @realize(h)
    return Tr(kP20) * (temperature(Stratosphere(), Tr(h)) / Tr(kT0)) ^ Tr(kDecend2)
end

@inline function pressure(::AboveStratopause, h::Real)
    @realize(h)
    return Tr(kP20) * (Tr(kH3) / Tr(kT0)) ^ Tr(kDecend2)
end

@inline function pressure(h::Real)::promote_type(Tf, typeof(h))
    alt = locate(h)
    return pressure(alt, h)
end

# * ===== PhysicalQuantity ===== * #

@inline function pressure(alt::AbstractAltitude, h::Height{T}) where {T<:AbstractFloat}
    p = pressure(alt, val(h))
    @realize(p)
    return Pressure{Tr}(Ref{Tr}(p))
end

@inline function pressure(h::Height{T}) where {T<:AbstractFloat}
    alt = locate(h)
    return pressure(alt, h)
end

@inline function pressure(
    rho::Density{T1},
    t::Temperature{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    rhoval = Tr(val(rho))
    tval = Tr(val(t))
    p = rhoval * tval * Tr(kR)
    return Pressure{Tr}(Ref{Tr}(p))
end

@inline function pressure(
    c::SoundSpeed{T1},
    rho::Density{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    cval = Tr(val(c))
    rhoval = Tr(val(rho))
    p = cval * cval / Tr(kGamma) * rhoval
    return Pressure{Tr}(Ref{Tr}(p))
end
