import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_perp_copytrade_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_perp_copytrade_aiMint st amt val = none := by
  simp [somnia_perp_copytrade_aiMint, hLock]

theorem somnia_perp_copytrade_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_perp_copytrade_aiUnitCostWei) : somnia_perp_copytrade_aiMint st amt val = none := by
  unfold somnia_perp_copytrade_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_perp_copytrade_ai_zero_owner_rejected (st : ContractState) :
    somnia_perp_copytrade_aiAcceptOwner st 0 = none := by
  simp [somnia_perp_copytrade_aiAcceptOwner]
end LeanVerify
