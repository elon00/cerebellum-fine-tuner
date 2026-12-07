import LeanVerify.Invariants
namespace LeanVerify
theorem cerebellum_fine_tuner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerebellum_fine_tunerMint st amt val = none := by
  simp [cerebellum_fine_tunerMint, hLock]

theorem cerebellum_fine_tuner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerebellum_fine_tunerUnitCostWei) : cerebellum_fine_tunerMint st amt val = none := by
  unfold cerebellum_fine_tunerMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerebellum_fine_tuner_zero_owner_rejected (st : ContractState) :
    cerebellum_fine_tunerAcceptOwner st 0 = none := by
  simp [cerebellum_fine_tunerAcceptOwner]
end LeanVerify
