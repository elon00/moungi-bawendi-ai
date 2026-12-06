import LeanVerify.Transitions
namespace LeanVerify
def moungi_bawendi_aiCurvePrice (supply : Nat) : Nat :=
  moungi_bawendi_aiInitialPrice + moungi_bawendi_aiSlope * supply
end LeanVerify
