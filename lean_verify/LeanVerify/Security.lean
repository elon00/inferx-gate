import LeanVerify.Invariants
namespace LeanVerify
theorem inferx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inferx_gateMint st amt val = none := by
  simp [inferx_gateMint, hLock]

theorem inferx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inferx_gateUnitCostWei) : inferx_gateMint st amt val = none := by
  unfold inferx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem inferx_gate_zero_owner_rejected (st : ContractState) :
    inferx_gateAcceptOwner st 0 = none := by
  simp [inferx_gateAcceptOwner]
end LeanVerify
