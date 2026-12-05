import LeanVerify.Correctness
namespace LeanVerify
def microtip_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (microtip_gateMint microtip_gateInit 2 (2 * microtip_gateUnitCostWei)).isSome = true := by decide
example : microtip_gateMint { microtip_gateInit with locked := 2 } 1 microtip_gateUnitCostWei = none := by decide
example : microtip_gateAcceptOwner microtip_gateInit 0 = none := by decide
end LeanVerify
