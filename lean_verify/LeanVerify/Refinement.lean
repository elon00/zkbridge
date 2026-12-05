import LeanVerify.Correctness
namespace LeanVerify
def zkbridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkbridgeMint zkbridgeInit 2 (2 * zkbridgeUnitCostWei)).isSome = true := by decide
example : zkbridgeMint { zkbridgeInit with locked := 2 } 1 zkbridgeUnitCostWei = none := by decide
example : zkbridgeAcceptOwner zkbridgeInit 0 = none := by decide
end LeanVerify
