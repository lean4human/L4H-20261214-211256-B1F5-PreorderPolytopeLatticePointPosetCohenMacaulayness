-- trureturing-ref: 6849a252a6de5d20761c387a947fcf23abd61f6c
import Target
import D5.S3.Combinatorics.Poset.PreorderPolytope.PreorderCohenMacaulay

universe u v

/-- Athanasiadis–Chapoton, arXiv:2605.26916v1, Question 4.6 (second clause).
The imported proof is from Trureturing commit `6849a252a6de5d20761c387a947fcf23abd61f6c`. -/
theorem wishpool_solution : wishpool_target_prop.{u, v} := by
  simpa only [wishpool_target_prop, PreorderCohenMacaulay.claim] using
    (PreorderCohenMacaulay.result.{u, v})
