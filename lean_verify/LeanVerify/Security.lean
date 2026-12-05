import LeanVerify.Invariants
namespace LeanVerify
theorem microtip_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : microtip_gateMint st amt val = none := by
  simp [microtip_gateMint, hLock]

theorem microtip_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * microtip_gateUnitCostWei) : microtip_gateMint st amt val = none := by
  unfold microtip_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem microtip_gate_zero_owner_rejected (st : ContractState) :
    microtip_gateAcceptOwner st 0 = none := by
  simp [microtip_gateAcceptOwner]
end LeanVerify
