import LeanVerify.Security
namespace LeanVerify
theorem factora_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : factora_runMint st amt val = some st') :
    st'.totalSupply <= factora_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold factora_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem factora_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : factora_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold factora_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
