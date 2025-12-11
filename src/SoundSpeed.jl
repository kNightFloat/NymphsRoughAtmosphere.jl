#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 20:38:55
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

export soundspeed

# * ===== Real ===== * #

@inline function soundspeed(alt::AbstractAltitude, h::Real)
    @realize(h)
    return sqrt(Tr(kR) * Tr(kGamma) * temperature(alt, h))
end

@inline function soundspeed(h::Real)::promote_type(Tf, typeof(h))
    alt = locate(h)
    return soundspeed(alt, h)
end

# * ===== PhysicalQuantity ===== * #

@inline function soundspeed(alt::AbstractAltitude, h::Height{T}) where {T<:AbstractFloat}
    c = soundspeed(alt, val(h))
    @realize(c)
    return SoundSpeed{Tr}(Ref{Tr}(c))
end

@inline function soundspeed(h::Height{T}) where {T<:AbstractFloat}
    alt = locate(h)
    return soundspeed(alt, h)
end

@inline function soundspeed(
    p::Pressure{T1},
    rho::Density{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    cval = sqrt(Tr(kR) * Tr(kGamma) * Tr(val(p)) / Tr(val(rho)))
    return SoundSpeed{Tr}(Ref{Tr}(cval))
end

@inline function soundspeed(t::Temperature{T}) where {T<:AbstractFloat}
    Tr = promote_type(Tf, T)
    cval = sqrt(Tr(kR) * Tr(kGamma) * Tr(val(t)))
    return SoundSpeed{Tr}(Ref{Tr}(cval))
end
