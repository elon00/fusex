import LeanVerify.Invariants
namespace LeanVerify
theorem fusex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fusexMint st amt val = none := by
  simp [fusexMint, hLock]

theorem fusex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fusexUnitCostWei) : fusexMint st amt val = none := by
  unfold fusexMint
  simp [Nat.not_le_of_lt hUnder]

theorem fusex_zero_owner_rejected (st : ContractState) :
    fusexAcceptOwner st 0 = none := by
  simp [fusexAcceptOwner]
end LeanVerify
