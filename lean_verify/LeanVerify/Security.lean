import LeanVerify.Invariants
namespace LeanVerify
theorem nexusseq_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusseq_gateMint st amt val = none := by
  simp [nexusseq_gateMint, hLock]

theorem nexusseq_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusseq_gateUnitCostWei) : nexusseq_gateMint st amt val = none := by
  unfold nexusseq_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusseq_gate_zero_owner_rejected (st : ContractState) :
    nexusseq_gateAcceptOwner st 0 = none := by
  simp [nexusseq_gateAcceptOwner]
end LeanVerify
