import LeanVerify.Security
namespace LeanVerify
theorem cerebellum_fine_tuner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cerebellum_fine_tunerMint st amt val = some st') :
    st'.totalSupply <= cerebellum_fine_tunerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cerebellum_fine_tunerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cerebellum_fine_tuner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cerebellum_fine_tunerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cerebellum_fine_tunerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
