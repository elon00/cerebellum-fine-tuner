import LeanVerify.Correctness
namespace LeanVerify
def cerebellum_fine_tunerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerebellum_fine_tunerMint cerebellum_fine_tunerInit 2 (2 * cerebellum_fine_tunerUnitCostWei)).isSome = true := by decide
example : cerebellum_fine_tunerMint { cerebellum_fine_tunerInit with locked := 2 } 1 cerebellum_fine_tunerUnitCostWei = none := by decide
example : cerebellum_fine_tunerAcceptOwner cerebellum_fine_tunerInit 0 = none := by decide
end LeanVerify
