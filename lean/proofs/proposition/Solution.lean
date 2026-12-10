-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.StatisticalMechanics.HardCore.MultivariateOccupancyRefutation

open D5.S3.StatisticalMechanics.HardCore

private theorem dsstConfigurations_eq {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] :
    IndependentPartitionDeletion.configurations G Finset.univ =
      dsstHardCoreConfigurations G := by
  apply Finset.ext
  intro I
  simp only [IndependentPartitionDeletion.configurations, dsstHardCoreConfigurations,
    Finset.mem_filter]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply MultivariateOccupancyRefutation.result
  intro n G adjDec lam hpos
  simpa only [MultivariateOccupancyRefutation.expectedSize,
    IndependentPartitionDeletion.partition, dsstConfigurations_eq, dsstHardCoreExpectedSize]
    using @h n G adjDec lam hpos
