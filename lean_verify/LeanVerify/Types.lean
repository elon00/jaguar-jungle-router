-- Grounded in jaguar-jungle-router (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jaguar_jungle_routerUnitCostWei : Nat := 100000
def jaguar_jungle_routerMaxCap : Nat := 10000
def jaguar_jungle_routerDecimals : Nat := 18
inductive JaguarJungleRouterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
