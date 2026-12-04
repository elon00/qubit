import LeanVerify.Invariants
namespace LeanVerify
theorem qubit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qubitMint st amt val = none := by
  simp [qubitMint, hLock]

theorem qubit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qubitUnitCostWei) : qubitMint st amt val = none := by
  unfold qubitMint
  simp [Nat.not_le_of_lt hUnder]

theorem qubit_zero_owner_rejected (st : ContractState) :
    qubitAcceptOwner st 0 = none := by
  simp [qubitAcceptOwner]
end LeanVerify
