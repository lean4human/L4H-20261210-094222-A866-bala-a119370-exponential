-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.PowerSeries.BalaA119370Exponential

theorem wishpool_solution : wishpool_target_prop := by
  rcases D5.S3.Combinatorics.PowerSeries.BalaA119370Exponential.result with
    ⟨hSource, hLogZero, _, hLogFinite, _, hExpFinite, hExpCoeff, hIdentityAndBranch⟩
  unfold wishpool_target_prop
  exact ⟨hSource, hLogZero, hLogFinite, hExpFinite, hExpCoeff, hIdentityAndBranch⟩
