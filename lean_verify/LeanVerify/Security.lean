import LeanVerify.Invariants
namespace LeanVerify
theorem strip_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stripMint st amt val = none := by
  simp [stripMint, hLock]

theorem strip_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stripUnitCostWei) : stripMint st amt val = none := by
  unfold stripMint
  simp [Nat.not_le_of_lt hUnder]

theorem strip_zero_owner_rejected (st : ContractState) :
    stripAcceptOwner st 0 = none := by
  simp [stripAcceptOwner]
end LeanVerify
