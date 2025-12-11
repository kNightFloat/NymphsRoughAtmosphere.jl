#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 20:20:43
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

export density

@inline function density(alt::AbstractAltitude, h::Real)
    @realize(h)
    return pressure(alt, h) / temperature(alt, h) / Tr(kR)
end

@inline function density(h::Real)::promote_type(Tf, typeof(h))
    alt = locate(h)
    return density(alt, h)
end

# * ===== PhysicalQuantity ===== * #

@inline function density(alt::AbstractAltitude, h::Height{T}) where {T<:AbstractFloat}
    rho = density(alt, val(h))
    @realize(rho)
    return Density{Tr}(Ref{Tr}(rho))
end

@inline function density(h::Height{T}) where {T<:AbstractFloat}
    alt = locate(h)
    return density(alt, h)
end

@inline function density(
    p::Pressure{T1},
    t::Temperature{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    rho = Tr(val(p)) / (Tr(kR) * Tr(val(t)))
    return Density{Tr}(Ref{Tr}(rho))
end

@inline function density(
    c::SoundSpeed{T1},
    p::Pressure{T2},
) where {T1<:AbstractFloat,T2<:AbstractFloat}
    Tr = promote_type(Tf, T1, T2)
    cval = Tr(val(c))
    rho = Tr(val(p)) * Tr(kGamma) / (cval * cval)
    return Density{Tr}(Ref{Tr}(rho))
end
