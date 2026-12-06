import LeanVerify.Correctness
namespace LeanVerify
def jaguar_jungle_routerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jaguar_jungle_routerMint jaguar_jungle_routerInit 2 (2 * jaguar_jungle_routerUnitCostWei)).isSome = true := by decide
example : jaguar_jungle_routerMint { jaguar_jungle_routerInit with locked := 2 } 1 jaguar_jungle_routerUnitCostWei = none := by decide
example : jaguar_jungle_routerAcceptOwner jaguar_jungle_routerInit 0 = none := by decide
end LeanVerify
