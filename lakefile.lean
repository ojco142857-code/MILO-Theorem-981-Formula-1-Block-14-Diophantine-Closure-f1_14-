import Lake
open Lake DSL

package «Teorema981BloqueF114» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema981BloqueF114» where
  roots := #[`Teorema981BloqueF114, `Teorema981BloqueF114Verificado]
