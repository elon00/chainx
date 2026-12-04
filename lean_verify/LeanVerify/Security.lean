import LeanVerify.Invariants
namespace LeanVerify
theorem chainx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chainxMint st amt val = none := by
  simp [chainxMint, hLock]

theorem chainx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chainxUnitCostWei) : chainxMint st amt val = none := by
  unfold chainxMint
  simp [Nat.not_le_of_lt hUnder]

theorem chainx_zero_owner_rejected (st : ContractState) :
    chainxAcceptOwner st 0 = none := by
  simp [chainxAcceptOwner]
end LeanVerify
