import LeanVerify.Invariants
namespace LeanVerify
theorem factora_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factora_runMint st amt val = none := by
  simp [factora_runMint, hLock]

theorem factora_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factora_runUnitCostWei) : factora_runMint st amt val = none := by
  unfold factora_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem factora_run_zero_owner_rejected (st : ContractState) :
    factora_runAcceptOwner st 0 = none := by
  simp [factora_runAcceptOwner]
end LeanVerify
