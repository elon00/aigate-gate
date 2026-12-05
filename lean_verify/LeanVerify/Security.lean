import LeanVerify.Invariants
namespace LeanVerify
theorem aigate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aigate_gateMint st amt val = none := by
  simp [aigate_gateMint, hLock]

theorem aigate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aigate_gateUnitCostWei) : aigate_gateMint st amt val = none := by
  unfold aigate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem aigate_gate_zero_owner_rejected (st : ContractState) :
    aigate_gateAcceptOwner st 0 = none := by
  simp [aigate_gateAcceptOwner]
end LeanVerify
