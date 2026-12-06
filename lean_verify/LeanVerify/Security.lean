import LeanVerify.Invariants
namespace LeanVerify
theorem shardx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shardx_lensMint st amt val = none := by
  simp [shardx_lensMint, hLock]

theorem shardx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shardx_lensUnitCostWei) : shardx_lensMint st amt val = none := by
  unfold shardx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem shardx_lens_zero_owner_rejected (st : ContractState) :
    shardx_lensAcceptOwner st 0 = none := by
  simp [shardx_lensAcceptOwner]
end LeanVerify
