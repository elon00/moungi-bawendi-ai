import LeanVerify.Invariants
namespace LeanVerify
theorem moungi_bawendi_ai_curve_price_nonzero (supply : Nat) :
    moungi_bawendi_aiCurvePrice supply > 0 := by
  unfold moungi_bawendi_aiCurvePrice moungi_bawendi_aiInitialPrice
  omega

theorem moungi_bawendi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : moungi_bawendi_aiDisburse st caller amt = none := by
  simp [moungi_bawendi_aiDisburse, hAuth]

theorem moungi_bawendi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : moungi_bawendi_aiDisburse st caller amt = none := by
  unfold moungi_bawendi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
