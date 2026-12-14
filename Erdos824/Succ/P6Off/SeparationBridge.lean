module

public import Erdos824.Succ.P6Off.PulledCutoff
public import Erdos824.Succ.P6Cut.Separation

@[expose] public section
namespace Erdos824.Succ.P6Off

theorem pulledCutoffSeparationTask_proof : PulledCutoffSeparationTask :=
  Erdos824.Succ.P6Cut.PulledCutoffSeparationTask_proof

example : PulledCutoffSeparationTask = Erdos824.Succ.P6Cut.PulledCutoffSeparationTask := rfl


end Erdos824.Succ.P6Off
