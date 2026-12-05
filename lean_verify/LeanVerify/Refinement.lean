import LeanVerify.Correctness
namespace LeanVerify
def factora_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factora_runMint factora_runInit 2 (2 * factora_runUnitCostWei)).isSome = true := by decide
example : factora_runMint { factora_runInit with locked := 2 } 1 factora_runUnitCostWei = none := by decide
example : factora_runAcceptOwner factora_runInit 0 = none := by decide
end LeanVerify
