import LeanVerify.Invariants
namespace LeanVerify
theorem j_j_thomson_ai_curve_price_nonzero (supply : Nat) :
    j_j_thomson_aiCurvePrice supply > 0 := by
  unfold j_j_thomson_aiCurvePrice j_j_thomson_aiInitialPrice
  omega

theorem j_j_thomson_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : j_j_thomson_aiDisburse st caller amt = none := by
  simp [j_j_thomson_aiDisburse, hAuth]

theorem j_j_thomson_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : j_j_thomson_aiDisburse st caller amt = none := by
  unfold j_j_thomson_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
