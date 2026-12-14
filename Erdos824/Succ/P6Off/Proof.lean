module

public import Erdos824.Succ.P6Off.Driver
public import Erdos824.Succ.P6Off.ReindexBridge
public import Erdos824.Succ.P6Off.SeparationBridge
public import Erdos824.Succ.P6Off.TailBridge
public import Erdos824.Succ.P6Off.AbsoluteBridge

@[expose] public section
namespace Erdos824.Succ.P6Off

/-- The literal off-diagonal estimate, with all derivative data and K₀ fixed
before the discrepancy exponent. -/
theorem offDiagonalShiftTask_proof : OffDiagonalShiftTask :=
  offDiagonalShiftTask_of_tasks offDiagonalReindexTask_proof pulledCutoffSeparationTask_proof
    absoluteDeterminantDyadTask_proof endpointSquareTask_proof

example : Erdos824.Succ.S56Core.OffDiagonalShiftTask := offDiagonalShiftTask_proof


end Erdos824.Succ.P6Off
