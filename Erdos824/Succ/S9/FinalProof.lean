module

public import Erdos824.Succ.S9.ConditionalAssembly
public import Erdos821.S9Div.DivisorCompensation
public import Erdos821.S9Mask.MaskHarmonicP
public import Erdos821.S9Norm.Normalization
public import Erdos824.Succ.S9Budget.Proof
public import Erdos824.Succ.P9.AssignmentSiftedBridge

@[expose] public section

namespace Erdos824.Succ

open Erdos821.Blueprint

theorem balanced_rough_bound_proof
    (hc : ClassicalInputs) (hs : SieveInputs) (δ : ℝ) (C : CandidateData)
    (hC : C.Geometry δ) (hb : C.Bounds δ) : BalancedRoughBound C :=
  Erdos824.Succ.S56Core.balanced_rough_bound_of_tasks
    Erdos821.S9Div.divisorCompensationTask_proof
    Erdos821.S56Core.MaskHarmonicPTask_proof
    Erdos824.Succ.S9Budget.pairSieveBudgetTask_proof
    Erdos824.Succ.S56Core.AssignmentSiftedBridgeTask_proof
    Erdos821.S9Norm.BalancedNormalizationTask_proof
    hc hs δ C hC hb

example : Erdos824.Succ.balanced_rough_bound_statement := @balanced_rough_bound_proof

end Erdos824.Succ

