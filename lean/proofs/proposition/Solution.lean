-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs.HardinA233141

open D5.S3.Combinatorics.TraceAvoidingArrays.ComplementaryPairs

theorem wishpool_solution : wishpool_target_prop := by
  have count_eq (n : ℕ) : hardinA233141Count n = HardinA233141.a n := by
    unfold hardinA233141Count HardinA233141.a
    refine congrArg Finset.card (Finset.ext fun A => ?_)
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using
      (Iff.rfl : hardinA233141Legal A ↔ HardinA233141.Legal A)
  simpa only [wishpool_target_prop, count_eq, HardinA233141.a] using
    HardinA233141.result
