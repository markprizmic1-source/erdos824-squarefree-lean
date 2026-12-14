module

public import Erdos824.Succ.P6Off.TailTask
public import Erdos821.P6Sq.AbsoluteDeterminantDyad

@[expose] public section

namespace Erdos824.Succ.P6Off

theorem absoluteDeterminantDyadTask_proof : AbsoluteDeterminantDyadTask :=
  Erdos821.P6Sq.absoluteDeterminantDyadTask_proof

example : AbsoluteDeterminantDyadTask = Erdos821.P6Sq.AbsoluteDeterminantDyadTask := rfl


end Erdos824.Succ.P6Off
