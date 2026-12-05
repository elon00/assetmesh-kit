-- Grounded in assetmesh-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetmesh_kitUnitCostWei : Nat := 100000
def assetmesh_kitMaxCap : Nat := 10000
def assetmesh_kitDecimals : Nat := 18
inductive AssetmeshKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
