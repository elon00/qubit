import LeanVerify.Security
namespace LeanVerify
theorem qubit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qubitMint st amt val = some st') :
    st'.totalSupply <= qubitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qubitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qubit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qubitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qubitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
