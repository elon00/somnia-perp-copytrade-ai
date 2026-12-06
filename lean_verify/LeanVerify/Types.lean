-- Grounded in somnia-perp-copytrade-ai (contracts/SOMCOPYProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_perp_copytrade_aiUnitCostWei : Nat := 100000
def somnia_perp_copytrade_aiMaxCap : Nat := 10000
def somnia_perp_copytrade_aiDecimals : Nat := 9
inductive SomniaPerpCopytradeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
