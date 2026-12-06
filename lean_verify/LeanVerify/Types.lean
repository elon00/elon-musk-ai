-- Grounded in elon-musk-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def elon_musk_aiUnitCostWei : Nat := 1
def elon_musk_aiMaxCap : Nat := 10000
def elon_musk_aiDecimals : Nat := 9
inductive ElonMuskAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
