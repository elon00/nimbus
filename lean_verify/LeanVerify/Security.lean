import LeanVerify.Invariants
namespace LeanVerify
theorem nimbus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nimbusMint st amt val = none := by
  simp [nimbusMint, hLock]

theorem nimbus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nimbusUnitCostWei) : nimbusMint st amt val = none := by
  unfold nimbusMint
  simp [Nat.not_le_of_lt hUnder]

theorem nimbus_zero_owner_rejected (st : ContractState) :
    nimbusAcceptOwner st 0 = none := by
  simp [nimbusAcceptOwner]
end LeanVerify
