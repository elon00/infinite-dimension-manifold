-- Grounded in infinite-dimension-manifold (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def infinite_dimension_manifoldUnitCostWei : Nat := 100000
def infinite_dimension_manifoldMaxCap : Nat := 10000
def infinite_dimension_manifoldDecimals : Nat := 18
inductive InfiniteDimensionManifoldErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
