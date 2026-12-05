import LeanVerify.Invariants
namespace LeanVerify
theorem zkbridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkbridgeMint st amt val = none := by
  simp [zkbridgeMint, hLock]

theorem zkbridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkbridgeUnitCostWei) : zkbridgeMint st amt val = none := by
  unfold zkbridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkbridge_zero_owner_rejected (st : ContractState) :
    zkbridgeAcceptOwner st 0 = none := by
  simp [zkbridgeAcceptOwner]
end LeanVerify
