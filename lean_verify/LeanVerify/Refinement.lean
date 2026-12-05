import LeanVerify.Correctness
namespace LeanVerify
def assetmesh_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetmesh_kitMint assetmesh_kitInit 2 (2 * assetmesh_kitUnitCostWei)).isSome = true := by decide
example : assetmesh_kitMint { assetmesh_kitInit with locked := 2 } 1 assetmesh_kitUnitCostWei = none := by decide
example : assetmesh_kitAcceptOwner assetmesh_kitInit 0 = none := by decide
end LeanVerify
