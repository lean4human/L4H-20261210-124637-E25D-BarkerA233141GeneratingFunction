-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233141

open D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs

theorem wishpool_solution : wishpool_target_prop := by
  have count_eq (n : ℕ) : hardinA233141Count n = HardinA233141.a n := by
    unfold hardinA233141Count HardinA233141.a
    refine congrArg Finset.card (Finset.ext fun A => ?_)
    have legal_iff : hardinA233141Legal A ↔ HardinA233141.Legal A := Iff.rfl
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using legal_iff
  unfold wishpool_target_prop
  calc
    _ = PowerSeries.mk (fun n => (HardinA233141.a n : ℚ)) := by
      refine congrArg PowerSeries.mk (funext fun n => ?_)
      exact congrArg (fun k : ℕ => (k : ℚ)) (count_eq n)
    _ = _ := HardinA233141.result
