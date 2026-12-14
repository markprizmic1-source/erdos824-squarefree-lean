module

public import Erdos824.Succ.P6Off.ReindexTask
public import Erdos824.Succ.P6Reidx.Reindex

@[expose] public section
namespace Erdos824.Succ.P6Off

theorem offDiagonalReindexTask_proof : OffDiagonalReindexTask :=
  Erdos824.Succ.P6Reidx.offDiagonalReindex_proof

example : OffDiagonalReindexTask = Erdos824.Succ.P6Reidx.OffDiagonalReindexTask := rfl


end Erdos824.Succ.P6Off
