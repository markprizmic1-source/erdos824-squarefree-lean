module

public import Erdos824.Succ.P6Off.AbsoluteTask
public import Erdos821.P6Sq.EndpointSquareTask

@[expose] public section

namespace Erdos824.Succ.P6Off

theorem endpointSquareTask_proof : EndpointSquareTask :=
  Erdos821.P6Sq.endpointSquareTask_proof

example : EndpointSquareTask = Erdos821.P6Sq.EndpointSquareTask := rfl


end Erdos824.Succ.P6Off
