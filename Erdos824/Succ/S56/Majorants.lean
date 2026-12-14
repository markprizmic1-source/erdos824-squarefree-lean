module

public import Erdos824.Succ.S56.MajorantsTask
public import Erdos821.P6Maj.Basic

@[expose] public section

namespace Erdos824.Succ.S56Core

theorem dyadic_majorants : DyadicMajorantsTask :=
  Erdos821.P6Maj.DyadicMajorantsTask_proof

example : DyadicMajorantsTask = Erdos821.P6Maj.DyadicMajorantsTask := rfl


end Erdos824.Succ.S56Core
