import LeanVerify.Invariants
namespace LeanVerify
theorem assetmesh_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetmesh_kitMint st amt val = none := by
  simp [assetmesh_kitMint, hLock]

theorem assetmesh_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetmesh_kitUnitCostWei) : assetmesh_kitMint st amt val = none := by
  unfold assetmesh_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetmesh_kit_zero_owner_rejected (st : ContractState) :
    assetmesh_kitAcceptOwner st 0 = none := by
  simp [assetmesh_kitAcceptOwner]
end LeanVerify
