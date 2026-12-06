-- Grounded in passporttrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def passporttrust_aiQuotaCap : Nat := 10000
def passporttrust_aiEpochUnit : Nat := 100000
inductive PassporttrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
