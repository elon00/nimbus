import LeanVerify.Security
namespace LeanVerify
theorem nimbus_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nimbusMint st amt val = some st') :
    st'.totalSupply <= nimbusMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nimbusMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nimbus_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nimbusMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nimbusMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
