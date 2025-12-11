#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 13:48:35
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

export temperature

# * ===== Real ===== * #

@inline function temperature(::BelowSeaLevel, h::Real)
    @realize(h)
    return Tr(kT0)
end

@inline function temperature(::Trosphere, h::Real)
    @realize(h)
    return Tr(kT0) - Tr(kLambda) * Tr(h)
end

@inline function temperature(::Tropopause, h::Real)
    @realize(h)
    return Tr(kTH)
end

@inline function temperature(::Stratosphere, h::Real)
    @realize(h)
    return Tr(kT20) - Tr(kLambda2) * (Tr(h) - Tr(kH2))
end

@inline function temperature(::AboveStratopause, h::Real)
    @realize(h)
    return Tr(kT20) - Tr(kLambda2) * (Tr(kH3) - Tr(kH2))
end

@inline function temperature(h::Real)::promote_type(Tf, typeof(h))
    alt = locate(h)
    return temperature(alt, h)
end

# * ===== PhysicalQuantity ===== * #

@inline function temperature(alt::AbstractAltitude, h::Height{T}) where {T<:AbstractFloat}
    t = temperature(alt, val(h))
    @realize(t)
    return Temperature{Tr}(Ref{Tr}(t))
end

@inline function temperature(h::Height{T}) where {T<:AbstractFloat}
    alt = locate(h)
    return temperature(alt, h)
end

@inline function temperature(
    p::Pressure{T1},
    rho::Density{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    pval = Tr(val(p))
    rhoval = Tr(val(rho))
    t = pval / rhoval / Tr(kR)
    return Temperature{Tr}(Ref{Tr}(t))
end

@inline function temperature(c::SoundSpeed{T}) where {T<:AbstractFloat}
    Tr = promote_type(Tf, T)
    cval = Tr(val(c))
    t = cval * cval / (Tr(kR) * Tr(kGamma))
    return Temperature{Tr}(Ref{Tr}(t))
end
