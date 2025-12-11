#=
  @ author: ChenyuBao <chenyu.bao@outlook.com>
  @ date: 2025-12-11 13:20:33
  @ license: MIT
  @ language: Julia
  @ declaration: NymphsRoughAtmosphere.jl is a rough model of atmosphere.
  @ description: /
 =#

# * physical constants
const kGamma::Tf = 1.4 # ratio of specific heat
const kR::Tf = 287.06 # ideal gas constant
const kTAbsolute::Tf = -273.15 # absolute zero
const kTH::Tf = -56.5 - kTAbsolute # temperature in stratosphere

# * standard parameters (parameters at 0 altitude)
const kT0::Tf = 15.0 - kTAbsolute
const kT0inv = 1 / kT0
const kP0::Tf = 1013.25e2
const kRho0::Tf = 1.225
const kC0::Tf = 340.294
const kG0::Tf = 9.80665

# * heat descending per meter
const kLambda::Tf = 6.5 / 1000
const kRatio::Tf = 5.494e-4 / -3.567e-3
const kLambda2::Tf = kLambda * kRatio

const kDecend1::Tf = kG0 / kR / kLambda
const kDecend2::Tf = kG0 / kR / kLambda2

# * height boundaries
const kH1::Tf = 11e3 # Trosphere height
const kH2::Tf = 20e3 # Tropopause height
const kH3::Tf = 27432.0 # Stratopause height

# * temperature and pressure at different heights
const kT11::Tf = 216.65 # temperature at Trosphere height
const kT20::Tf = 216.65 # temperature at Tropopause height
const kP11::Tf = 226.32e2 # pressure at Trosphere height
const kP20::Tf = 5475.06 # pressure at Tropopause height
