#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 13:28:20
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

export val

export Height
export Temperature
export Pressure
export Density
export SoundSpeed

abstract type AbstractPhysicalQuantity{T<:AbstractFloat} end

# * ===== ===== Common Functions ===== * #

@inline function Base.show(io::IO, q::AbstractPhysicalQuantity{T}) where {T<:AbstractFloat}
    print(io, "$(typeof(q))($(val(q)))")
end

@inline function val(q::AbstractPhysicalQuantity{T})::T where {T<:AbstractFloat}
    return getfield(q, :value_).x
end

@inline function Base.:+(a::PQ, b::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(val(b)))
    return PQ(Tr(val(a)) + Tr(val(b)))
end

@inline function Base.:+(a::PQ, b::Real) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(val(a)) + Tr(b))
end

@inline function Base.:+(b::Real, a::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(b) + Tr(val(a)))
end

@inline function Base.:-(a::PQ, b::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(val(b)))
    return PQ(Tr(val(a)) - Tr(val(b)))
end

@inline function Base.:-(a::PQ, b::Real) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(val(a)) - Tr(b))
end

@inline function Base.:-(b::Real, a::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(b) - Tr(val(a)))
end

@inline function Base.:*(a::PQ, b::Real) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(val(a)) * Tr(b))
end

@inline function Base.:*(b::Real, a::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(b) * Tr(val(a)))
end

@inline function Base.:/(a::PQ, b::Real) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(val(a)) / Tr(b))
end

@inline function Base.:/(b::Real, a::PQ) where {PQ<:AbstractPhysicalQuantity}
    Tr = promote_type(Tf, typeof(val(a)), typeof(b))
    return PQ(Tr(b) / Tr(val(a)))
end

struct Height{T<:AbstractFloat} <: AbstractPhysicalQuantity{T}
    value_::Ref{T}
end

# * ===== Detailed PhysicalQuantity Types ===== * #

@inline function Height(h::Real)::Height{promote_type(Tf, typeof(h))}
    Tr = promote_type(Tf, typeof(h))
    return Height{Tr}(Ref{Tr}(Tr(h)))
end

struct Temperature{T<:AbstractFloat} <: AbstractPhysicalQuantity{T}
    value_::Ref{T}
end

@inline function Temperature(t::Real)::Temperature{promote_type(Tf, typeof(t))}
    Tr = promote_type(Tf, typeof(t))
    return Temperature{Tr}(Ref{Tr}(Tr(t)))
end

struct Pressure{T<:AbstractFloat} <: AbstractPhysicalQuantity{T}
    value_::Ref{T}
end

@inline function Pressure(p::Real)::Pressure{promote_type(Tf, typeof(p))}
    Tr = promote_type(Tf, typeof(p))
    return Pressure{Tr}(Ref{Tr}(Tr(p)))
end

struct Density{T<:AbstractFloat} <: AbstractPhysicalQuantity{T}
    value_::Ref{T}
end

@inline function Density(d::Real)::Density{promote_type(Tf, typeof(d))}
    Tr = promote_type(Tf, typeof(d))
    return Density{Tr}(Ref{Tr}(Tr(d)))
end

struct SoundSpeed{T<:AbstractFloat} <: AbstractPhysicalQuantity{T}
    value_::Ref{T}
end

@inline function SoundSpeed(v::Real)::SoundSpeed{promote_type(Tf, typeof(v))}
    Tr = promote_type(Tf, typeof(v))
    return SoundSpeed{Tr}(Ref{Tr}(Tr(v)))
end
