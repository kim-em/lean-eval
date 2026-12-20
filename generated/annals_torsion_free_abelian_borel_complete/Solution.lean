import ChallengeDeps
import Submission

open PaoliniShelah
open FirstOrder FirstOrder.Language Set
open TauCeti

theorem tfab_borelComplete :
    FunctionalConfiguration.BorelComplete tfabClass ∧
      ∃ B : RelationalConfiguration.graphClass → tfabClass, Continuous B ∧
        ∀ H₁ H₂ : RelationalConfiguration.graphClass,
          RelationalConfiguration.isoSetoid Language.graph ℕ H₁ H₂ ↔
            FunctionalConfiguration.isoSetoid Language.group ℕ (B H₁) (B H₂) := by
  exact Submission.tfab_borelComplete
