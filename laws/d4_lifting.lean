import glean.speak
open glean

/-! closed-world reversible Le Gall 5/3 integer lifting wavelet and D4 lattice basis law for pulsar.
    written once and forward: cdf53_lift matches pbit_sm_cdf53_lift_fwd, and
    compiler-generated cdf53_lift_back matches pbit_sm_cdf53_lift_inv bit-for-bit.
    d4_encode maps even-sum D4 lattice points into Z^4 basis coordinates and d4_encode_back recovers them exactly. -/

world pulsar_lift closed where
  registers
    s_even[i < 64] : i32
    d_odd[i < 64]  : i32
    d4[k < 4]      : i32
    z[k < 4]       : i32

/-- reversible CDF-5/3 integer lifting step (predict then update) -/
law cdf53_lift(n_half) of pulsar_lift {
  each i < n_half {
    let nxt = i + 1 < n_half ? i + 1 : n_half - 1
    d_odd[i] -= (s_even[i] + s_even[nxt]) >> 1
  }
  each i < n_half {
    let prv = i > 0 ? i - 1 : 0
    s_even[i] += (d_odd[prv] + d_odd[i] + 2) >> 2
  }
}

/-- reversible D4 lattice basis coordinate encoding: moves even-sum d4[0..3] into z[0..3] and zeroes d4[0..3] -/
law d4_basis() of pulsar_lift {
  z[3] += d4[3]
  z[2] += z[3] + d4[2]
  z[1] += z[2] + d4[1]
  z[0] += (d4[0] + z[1]) >> 1
  d4[3] -= z[3]
  d4[2] -= z[2] - z[3]
  d4[1] -= z[1] - z[2]
  d4[0] -= 2 * z[0] - z[1]
}

def main : IO Unit := speak "" pulsar_lift [cdf53_lift.c, d4_basis.c]
