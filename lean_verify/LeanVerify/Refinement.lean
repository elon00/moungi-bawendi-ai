import LeanVerify.Correctness
namespace LeanVerify
def moungi_bawendi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (moungi_bawendi_aiDisburse moungi_bawendi_aiInitReserve 7 200).isSome = true := by decide
example : moungi_bawendi_aiDisburse moungi_bawendi_aiInitReserve 9 200 = none := by decide
example : moungi_bawendi_aiDisburse moungi_bawendi_aiInitReserve 7 600 = none := by decide
end LeanVerify
