import LeanVerify.Invariants
namespace LeanVerify
theorem jaguar_jungle_router_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jaguar_jungle_routerMint st amt val = none := by
  simp [jaguar_jungle_routerMint, hLock]

theorem jaguar_jungle_router_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jaguar_jungle_routerUnitCostWei) : jaguar_jungle_routerMint st amt val = none := by
  unfold jaguar_jungle_routerMint
  simp [Nat.not_le_of_lt hUnder]

theorem jaguar_jungle_router_zero_owner_rejected (st : ContractState) :
    jaguar_jungle_routerAcceptOwner st 0 = none := by
  simp [jaguar_jungle_routerAcceptOwner]
end LeanVerify
