import Mathlib.Tactic

namespace CuadradosMagicos3x3.Teorema981

/-!
Teorema #981 del Índice Maestro de MILO (`f1_14`, Sección 8.55,
`FORMAL_N3/CierreAislado6M_8_55.lean` línea 218).
Incluye el extracto puro `f1_14`, cuatro motores estructurales (fórmula cerrada
y simetría mod 289 alrededor de `j = 144`, sonidez de la criba cuadrática de 15 módulos,
reducción exacta `mod 289` a las raíces `61` y `228`, y puente diofántico completo
para el bloque `140 ≤ j < 150`) y el Teorema Maestro integrado.
-/

def esNoResiduo17 (n : Nat) : Bool :=
  let r := n % 17
  r == 3 || r == 5 || r == 6 || r == 7 || r == 10 || r == 11 || r == 12 || r == 14

def pasaFiltrosN854 (n : Nat) : Bool :=
  (n % 8 == 1) && esNoResiduo17 n && (!(n % 3 == 0) || (n % 9 == 0))

def esSq16 (x : Nat) : Bool :=
  let r := x % 16; r == 0 || r == 1 || r == 4 || r == 9
def esSq9 (x : Nat) : Bool :=
  let r := x % 9; r == 0 || r == 1 || r == 4 || r == 7
def esSq5 (x : Nat) : Bool :=
  let r := x % 5; r == 0 || r == 1 || r == 4
def esSq7 (x : Nat) : Bool :=
  let r := x % 7; r == 0 || r == 1 || r == 2 || r == 4
def esSq11 (x : Nat) : Bool :=
  let r := x % 11; r == 0 || r == 1 || r == 3 || r == 4 || r == 5 || r == 9
def esSq13 (x : Nat) : Bool :=
  let r := x % 13; r == 0 || r == 1 || r == 3 || r == 4 || r == 9 || r == 10 || r == 12
def esSq19 (x : Nat) : Bool :=
  let r := x % 19
  r == 0 || r == 1 || r == 4 || r == 5 || r == 6 || r == 7 || r == 9 || r == 11 || r == 16 || r == 17
def esSq23 (x : Nat) : Bool :=
  let r := x % 23
  r == 0 || r == 1 || r == 2 || r == 3 || r == 4 || r == 6 || r == 8 || r == 9 || r == 12 ||
  r == 13 || r == 16 || r == 18
def esSq29 (x : Nat) : Bool :=
  let r := x % 29
  r == 0 || r == 1 || r == 4 || r == 5 || r == 6 || r == 7 || r == 9 || r == 13 || r == 16 ||
  r == 20 || r == 22 || r == 23 || r == 24 || r == 25 || r == 28
def esSq31 (x : Nat) : Bool :=
  let r := x % 31
  r == 0 || r == 1 || r == 2 || r == 4 || r == 5 || r == 7 || r == 8 || r == 9 || r == 10 ||
  r == 14 || r == 16 || r == 18 || r == 19 || r == 20 || r == 25 || r == 28
def esSq37 (x : Nat) : Bool :=
  let r := x % 37
  r == 0 || r == 1 || r == 3 || r == 4 || r == 7 || r == 9 || r == 10 || r == 11 || r == 12 ||
  r == 16 || r == 21 || r == 25 || r == 26 || r == 27 || r == 28 || r == 30 || r == 33 ||
  r == 34 || r == 36
def esSq41 (x : Nat) : Bool :=
  let r := x % 41
  r == 0 || r == 1 || r == 2 || r == 4 || r == 5 || r == 8 || r == 9 || r == 10 || r == 16 ||
  r == 18 || r == 20 || r == 21 || r == 23 || r == 25 || r == 31 || r == 32 || r == 33 ||
  r == 36 || r == 37 || r == 39 || r == 40
def esSq43 (x : Nat) : Bool :=
  let r := x % 43
  r == 0 || r == 1 || r == 4 || r == 6 || r == 9 || r == 10 || r == 11 || r == 13 || r == 14 ||
  r == 15 || r == 16 || r == 17 || r == 21 || r == 23 || r == 24 || r == 25 || r == 31 ||
  r == 35 || r == 36 || r == 38 || r == 40 || r == 41
def esSq47 (x : Nat) : Bool :=
  let r := x % 47
  r == 0 || r == 1 || r == 2 || r == 3 || r == 4 || r == 6 || r == 7 || r == 8 || r == 9 ||
  r == 12 || r == 14 || r == 16 || r == 17 || r == 18 || r == 21 || r == 24 || r == 25 ||
  r == 27 || r == 28 || r == 32 || r == 34 || r == 36 || r == 37 || r == 42
def esSq53 (x : Nat) : Bool :=
  let r := x % 53
  r == 0 || r == 1 || r == 4 || r == 6 || r == 7 || r == 9 || r == 10 || r == 11 || r == 13 ||
  r == 15 || r == 16 || r == 17 || r == 24 || r == 25 || r == 28 || r == 29 || r == 36 ||
  r == 37 || r == 38 || r == 40 || r == 42 || r == 43 || r == 44 || r == 46 || r == 47 ||
  r == 49 || r == 52

def pasaQR6M (x : Nat) : Bool :=
  esSq16 x && esSq9 x && esSq5 x && esSq7 x && esSq11 x && esSq13 x && esSq19 x &&
  esSq23 x && esSq29 x && esSq31 x && esSq37 x && esSq41 x && esSq43 x && esSq47 x && esSq53 x

def allRange : Nat → Nat → (Nat → Bool) → Bool
  | _, 0, _ => true
  | a, n + 1, f => f a && allRange (a + 1) n f

def parLibre6M (g g2 r0 q : Nat) : Bool :=
  let k := r0 + 289 * q
  let k9 := 9 * k * k
  if g2 < k9 then true
  else
    let l2 := g2 - k9
    if !pasaQR6M l2 then true
    else
      let n := (g2 - 8 * k * k) / 289
      if n == 0 || 6034536 < n then true
      else if !pasaFiltrosN854 n then true
      else Nat.gcd g n != 1

def raizLibre6M (g g2 c : Nat) : Bool :=
  let r0 := (c * g) % 289
  allRange 0 50 (parLibre6M g g2 r0) &&
  allRange 50 50 (parLibre6M g g2 r0) &&
  allRange 100 50 (parLibre6M g g2 r0)

def gLibre6M (g : Nat) : Bool :=
  if g % 17 == 0 || g % 2 == 0 || 125282 < g then true
  else
    let g2 := g * g
    raizLibre6M g g2 61 && raizLibre6M g g2 228

def f1Libre (inicio len : Nat) : Bool :=
  allRange inicio len (fun j => gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2))

/-- Teorema #981 del Índice Maestro de MILO (`f1_14`). -/
theorem f1_14 : f1Libre 140 10 = true := by decide

/--
Motor 1 (Fórmula cerrada, paridad impar, acotación y simetría mod 289 alrededor de `j = 144`):
Para todo `j : ℕ`, la Fórmula 1 simplifica exactamente a `2*j^2 + 2*j + 41761`, es siempre
impar, queda acotada en `[81241, 86461]` para `140 ≤ j < 150`, y cumple la identidad de
desplazamiento `2*(144 + d)^2 + 2*(144 + d) + 41761 = 289^2 + 2*289*d + 2*d^2` (con `17 ∣ g(144)`).
-/
theorem formula_cerrada_y_simetria_f1_14 :
    (∀ j : ℕ, (83521 + (2 * j + 1) * (2 * j + 1)) / 2 = 2 * j * j + 2 * j + 41761) ∧
    (∀ j : ℕ, ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) % 2 = 1) ∧
    (∀ j : ℕ, 140 ≤ j → j < 150 →
      81241 ≤ (83521 + (2 * j + 1) * (2 * j + 1)) / 2 ∧
      (83521 + (2 * j + 1) * (2 * j + 1)) / 2 ≤ 86461) ∧
    (∀ d : ℤ, 2 * (144 + d) ^ 2 + 2 * (144 + d) + 41761 = 289 ^ 2 + 2 * 289 * d + 2 * d ^ 2) ∧
    ((83521 + (2 * 144 + 1) * (2 * 144 + 1)) / 2 = 83521 ∧ 17 ∣ (83521 : ℕ)) := by
  have hform : ∀ j : ℕ, (83521 + (2 * j + 1) * (2 * j + 1)) / 2 = 2 * j * j + 2 * j + 41761 := by
    intro j
    have heq : 83521 + (2 * j + 1) * (2 * j + 1) = 2 * (2 * j * j + 2 * j + 41761) := by ring
    rw [heq, Nat.mul_div_right _ (by norm_num)]
  refine ⟨hform, ?_, ?_, ?_, ?_⟩
  · intro j
    rw [hform j]
    have hpar : 2 * j * j + 2 * j + 41761 = 2 * (j * j + j + 20880) + 1 := by ring
    rw [hpar]
    omega
  · intro j hj1 hj2
    rw [hform j]
    constructor <;> nlinarith
  · intro d
    ring
  · exact ⟨by norm_num, ⟨4913, by norm_num⟩⟩

private lemma sq_mod_sound (m : Nat) (hm : 0 < m) (f : Nat → Bool)
    (hmod : ∀ x, f x = f (x % m))
    (hfin : ∀ r : Fin m, f (r.1 * r.1) = true) (L : Nat) :
    f (L * L) = true := by
  rw [hmod (L * L), Nat.mul_mod, ← hmod ((L % m) * (L % m))]
  exact hfin ⟨L % m, Nat.mod_lt L hm⟩

/--
Motor 2a (Sonidez de la criba de residuos cuadráticos `pasaQR6M` sobre 15 módulos):
Todo cuadrado perfecto `L * L` pasa simultáneamente los 15 filtros modulares.
-/
theorem pasaQR6M_sq (L : Nat) : pasaQR6M (L * L) = true := by
  have h16 : esSq16 (L * L) = true := sq_mod_sound 16 (by norm_num) esSq16 (fun _ => by simp [esSq16]) (by decide) L
  have h9  : esSq9  (L * L) = true := sq_mod_sound 9  (by norm_num) esSq9  (fun _ => by simp [esSq9])  (by decide) L
  have h5  : esSq5  (L * L) = true := sq_mod_sound 5  (by norm_num) esSq5  (fun _ => by simp [esSq5])  (by decide) L
  have h7  : esSq7  (L * L) = true := sq_mod_sound 7  (by norm_num) esSq7  (fun _ => by simp [esSq7])  (by decide) L
  have h11 : esSq11 (L * L) = true := sq_mod_sound 11 (by norm_num) esSq11 (fun _ => by simp [esSq11]) (by decide) L
  have h13 : esSq13 (L * L) = true := sq_mod_sound 13 (by norm_num) esSq13 (fun _ => by simp [esSq13]) (by decide) L
  have h19 : esSq19 (L * L) = true := sq_mod_sound 19 (by norm_num) esSq19 (fun _ => by simp [esSq19]) (by decide) L
  have h23 : esSq23 (L * L) = true := sq_mod_sound 23 (by norm_num) esSq23 (fun _ => by simp [esSq23]) (by decide) L
  have h29 : esSq29 (L * L) = true := sq_mod_sound 29 (by norm_num) esSq29 (fun _ => by simp [esSq29]) (by decide) L
  have h31 : esSq31 (L * L) = true := sq_mod_sound 31 (by norm_num) esSq31 (fun _ => by simp [esSq31]) (by decide) L
  have h37 : esSq37 (L * L) = true := sq_mod_sound 37 (by norm_num) esSq37 (fun _ => by simp [esSq37]) (by decide) L
  have h41 : esSq41 (L * L) = true := sq_mod_sound 41 (by norm_num) esSq41 (fun _ => by simp [esSq41]) (by decide) L
  have h43 : esSq43 (L * L) = true := sq_mod_sound 43 (by norm_num) esSq43 (fun _ => by simp [esSq43]) (by decide) L
  have h47 : esSq47 (L * L) = true := sq_mod_sound 47 (by norm_num) esSq47 (fun _ => by simp [esSq47]) (by decide) L
  have h53 : esSq53 (L * L) = true := sq_mod_sound 53 (by norm_num) esSq53 (fun _ => by simp [esSq53]) (by decide) L
  simp [pasaQR6M, h16, h9, h5, h7, h11, h13, h19, h23, h29, h31, h37, h41, h43, h47, h53]

/-- Motor 2b (Sonidez del cuantificador booleano `allRange`). -/
theorem allRange_sound : ∀ n a (f : Nat → Bool),
    allRange a n f = true → ∀ x, a ≤ x → x < a + n → f x = true
  | 0, _, _, _, _, h1, h2 => by omega
  | n + 1, a, f, h, x, h1, h2 => by
    simp only [allRange, Bool.and_eq_true] at h
    by_cases hax : x = a
    · subst hax; exact h.1
    · exact allRange_sound n (a + 1) f h.2 x (by omega) (by omega)

/--
Motor 3 (Reducción algebraica exacta `mod 289` a las dos raíces `61` y `228`):
Si `17 ∤ g` y `289 ∣ g^2 - 8*K^2`, entonces necesariamente `K ≡ 61*g` o `K ≡ 228*g (mod 289)`.
-/
theorem reduccion_mod289_raices_61_228 (g K : ℕ)
    (hg17 : ¬ (17 ∣ g))
    (hdvd : (289 : ℤ) ∣ ((g : ℤ) ^ 2 - 8 * (K : ℤ) ^ 2)) :
    K % 289 = (61 * g) % 289 ∨ K % 289 = (228 * g) % 289 := by
  have hprod_dvd : (289 : ℤ) ∣ 8 * (((K : ℤ) - 61 * (g : ℤ)) * ((K : ℤ) + 61 * (g : ℤ))) := by
    obtain ⟨q, hq⟩ := hdvd
    refine ⟨-(q + 103 * (g : ℤ) ^ 2), ?_⟩
    have h8_61 : (8 : ℤ) * 61 ^ 2 = 103 * 289 + 1 := by norm_num
    calc 8 * (((K : ℤ) - 61 * (g : ℤ)) * ((K : ℤ) + 61 * (g : ℤ)))
        = 8 * (K : ℤ) ^ 2 - (8 * 61 ^ 2) * (g : ℤ) ^ 2 := by ring
      _ = 8 * (K : ℤ) ^ 2 - (103 * 289 + 1) * (g : ℤ) ^ 2 := by rw [h8_61]
      _ = -((g : ℤ) ^ 2 - 8 * (K : ℤ) ^ 2) - 289 * (103 * (g : ℤ) ^ 2) := by ring
      _ = -(289 * q) - 289 * (103 * (g : ℤ) ^ 2) := by rw [hq]
      _ = 289 * -(q + 103 * (g : ℤ) ^ 2) := by ring
  have h289_prod : (289 : ℤ) ∣ ((K : ℤ) - 61 * (g : ℤ)) * ((K : ℤ) + 61 * (g : ℤ)) := by
    have hcop : IsCoprime (289 : ℤ) 8 := ⟨1, -36, by norm_num⟩
    exact hcop.dvd_of_dvd_mul_left hprod_dvd
  have h17_prime : Prime (17 : ℤ) := Nat.prime_iff_prime_int.mp (by decide)
  have hnot_both : ¬ ((17 : ℤ) ∣ ((K : ℤ) - 61 * (g : ℤ)) ∧ (17 : ℤ) ∣ ((K : ℤ) + 61 * (g : ℤ))) := by
    rintro ⟨hsub, hadd⟩
    have h122 : (17 : ℤ) ∣ 122 * (g : ℤ) := by
      have : 122 * (g : ℤ) = ((K : ℤ) + 61 * (g : ℤ)) - ((K : ℤ) - 61 * (g : ℤ)) := by ring
      rw [this]; exact dvd_sub hadd hsub
    have h17g_z : (17 : ℤ) ∣ (g : ℤ) := by
      have h122' : (17 : ℤ) ∣ 3 * (g : ℤ) := by
        obtain ⟨t, ht⟩ := h122; refine ⟨t - 7 * (g : ℤ), ?_⟩; linarith
      have hcop3 : IsCoprime (17 : ℤ) 3 := ⟨-1, 6, by norm_num⟩
      exact hcop3.dvd_of_dvd_mul_left h122'
    exact hg17 (Int.ofNat_dvd.mp h17g_z)
  have hor289 : (289 : ℤ) ∣ ((K : ℤ) - 61 * (g : ℤ)) ∨ (289 : ℤ) ∣ ((K : ℤ) + 61 * (g : ℤ)) := by
    have h289_eq : (289 : ℤ) = 17 ^ 2 := by norm_num
    rw [h289_eq] at h289_prod ⊢
    by_cases h1 : (17 : ℤ) ∣ ((K : ℤ) - 61 * (g : ℤ))
    · left
      have hnot2 : ¬ ((17 : ℤ) ∣ ((K : ℤ) + 61 * (g : ℤ))) := fun h2 => hnot_both ⟨h1, h2⟩
      exact ((h17_prime.coprime_iff_not_dvd.mpr hnot2).pow_left).dvd_of_dvd_mul_right h289_prod
    · right
      exact ((h17_prime.coprime_iff_not_dvd.mpr h1).pow_left).dvd_of_dvd_mul_left h289_prod
  rcases hor289 with ⟨q, hq⟩ | ⟨q, hq⟩
  · left
    have hz : ((K % 289 : ℕ) : ℤ) = (((61 * g) % 289 : ℕ) : ℤ) := by
      push_cast; omega
    exact Int.ofNat.inj hz
  · right
    have hz : ((K % 289 : ℕ) : ℤ) = (((228 * g) % 289 : ℕ) : ℤ) := by
      push_cast; omega
    exact Int.ofNat.inj hz

/--
Motor 4 (Puente diofántico completo del Teorema #981 `f1_14`):
En todo el bloque `140 ≤ j < 150` de la Fórmula 1 (`|g| = (83521 + (2*j + 1)^2)/2`),
no existe ninguna solución entera `(N_star, g, K1, L1)` con `1 ≤ N_star ≤ 6034536`,
`pasaFiltrosN854 N_star.toNat = true`, `Nat.Coprime g.natAbs N_star.toNat`, `17 ∤ g`,
`K1^2 + L1^2 = 289 * N_star` y `9 * K1^2 + L1^2 = g^2`.
-/
theorem cierre_diofantino_bloque_f1_14
    (j : ℕ) (hj1 : 140 ≤ j) (hj2 : j < 150)
    (N_star g K1 L1 : ℤ)
    (hN_pos : 1 ≤ N_star)
    (hN_hi : N_star ≤ 6034536)
    (hfilt : pasaFiltrosN854 N_star.toNat = true)
    (hcop_gN : Nat.Coprime g.natAbs N_star.toNat)
    (hg17 : ¬ (17 : ℤ) ∣ g)
    (hgj : g.natAbs = (83521 + (2 * j + 1) * (2 * j + 1)) / 2)
    (h1 : K1 ^ 2 + L1 ^ 2 = 289 * N_star)
    (h2 : 9 * K1 ^ 2 + L1 ^ 2 = g ^ 2) :
    False := by
  have hN_nonneg : 0 ≤ N_star := by omega
  have hN_toNat : (N_star.toNat : ℤ) = N_star := Int.toNat_of_nonneg hN_nonneg
  have hg_libre : gLibre6M g.natAbs = true := by
    rw [hgj]
    exact allRange_sound 10 140 _ f1_14 j hj1 (by omega)
  have hg_odd : g.natAbs % 2 = 1 := by
    rw [hgj]
    exact formula_cerrada_y_simetria_f1_14.2.1 j
  have hg_le : g.natAbs ≤ 86461 := by
    rw [hgj]
    exact (formula_cerrada_y_simetria_f1_14.2.2.1 j hj1 hj2).2
  have hg17_nat : ¬ (17 ∣ g.natAbs) := fun h => hg17 (Int.natCast_dvd.mpr h)
  have hg_mod17 : g.natAbs % 17 ≠ 0 := fun h0 => hg17_nat (Nat.dvd_of_mod_eq_zero h0)
  have hcond_g : (g.natAbs % 17 == 0 || g.natAbs % 2 == 0 || 125282 < g.natAbs) = false := by
    have h17f : (g.natAbs % 17 == 0) = false := beq_false_of_ne hg_mod17
    have h2f : (g.natAbs % 2 == 0) = false := beq_false_of_ne (by omega)
    have hltf : decide (125282 < g.natAbs) = false := decide_eq_false (by omega)
    simp [h17f, h2f, hltf]
  dsimp [gLibre6M] at hg_libre
  rw [hcond_g] at hg_libre
  simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true] at hg_libre
  have hdvd289 : (289 : ℤ) ∣ ((g.natAbs : ℤ) ^ 2 - 8 * (K1.natAbs : ℤ) ^ 2) := by
    have hg_sq : (g.natAbs : ℤ) ^ 2 = g ^ 2 := by simp
    have hK_sq : (K1.natAbs : ℤ) ^ 2 = K1 ^ 2 := by simp
    refine ⟨N_star, ?_⟩; linarith
  have hor := reduccion_mod289_raices_61_228 g.natAbs K1.natAbs hg17_nat hdvd289
  have h9K_le : 9 * K1.natAbs * K1.natAbs ≤ g.natAbs * g.natAbs := by
    have hz : ((9 * K1.natAbs * K1.natAbs : ℕ) : ℤ) ≤ ((g.natAbs * g.natAbs : ℕ) : ℤ) := by
      have hg_sq : (g.natAbs : ℤ) * (g.natAbs : ℤ) = g ^ 2 := by rw [← sq]; simp
      have hK_sq : (K1.natAbs : ℤ) * (K1.natAbs : ℤ) = K1 ^ 2 := by rw [← sq]; simp
      simp only [Nat.cast_mul, Nat.cast_ofNat]
      nlinarith [sq_nonneg L1]
    exact_mod_cast hz
  have h8K_le : 8 * K1.natAbs * K1.natAbs ≤ g.natAbs * g.natAbs := by nlinarith
  have hL2_eq : g.natAbs * g.natAbs - 9 * K1.natAbs * K1.natAbs = L1.natAbs * L1.natAbs := by
    have hz : ((g.natAbs * g.natAbs - 9 * K1.natAbs * K1.natAbs : ℕ) : ℤ) =
        ((L1.natAbs * L1.natAbs : ℕ) : ℤ) := by
      rw [Nat.cast_sub h9K_le]
      have hg_sq : (g.natAbs : ℤ) * (g.natAbs : ℤ) = g ^ 2 := by rw [← sq]; simp
      have hK_sq : (K1.natAbs : ℤ) * (K1.natAbs : ℤ) = K1 ^ 2 := by rw [← sq]; simp
      have hL_sq : (L1.natAbs : ℤ) * (L1.natAbs : ℤ) = L1 ^ 2 := by rw [← sq]; simp
      simp only [Nat.cast_mul, Nat.cast_ofNat]
      linarith
    exact Int.ofNat.inj hz
  have hN_eq : (g.natAbs * g.natAbs - 8 * K1.natAbs * K1.natAbs) / 289 = N_star.toNat := by
    have hnum : g.natAbs * g.natAbs - 8 * K1.natAbs * K1.natAbs = 289 * N_star.toNat := by
      have hz : ((g.natAbs * g.natAbs - 8 * K1.natAbs * K1.natAbs : ℕ) : ℤ) =
          ((289 * N_star.toNat : ℕ) : ℤ) := by
        rw [Nat.cast_sub h8K_le]
        have hg_sq : (g.natAbs : ℤ) * (g.natAbs : ℤ) = g ^ 2 := by rw [← sq]; simp
        have hK_sq : (K1.natAbs : ℤ) * (K1.natAbs : ℤ) = K1 ^ 2 := by rw [← sq]; simp
        simp only [Nat.cast_mul, Nat.cast_ofNat]
        rw [hN_toNat]; linarith
      exact Int.ofNat.inj hz
    rw [hnum, Nat.mul_div_right _ (by norm_num)]
  have hK_le : K1.natAbs ≤ 28820 := by
    by_contra hgt
    have hKge : 28821 ≤ K1.natAbs := by omega
    have hKsq : 830650041 ≤ K1.natAbs * K1.natAbs := by
      have h1' : 28821 * 28821 ≤ K1.natAbs * K1.natAbs := Nat.mul_le_mul hKge hKge
      have h2' : 28821 * 28821 = 830650041 := by norm_num
      omega
    have hgsq : g.natAbs * g.natAbs ≤ 7475504521 := by
      have h1' : g.natAbs * g.natAbs ≤ 86461 * 86461 := Nat.mul_le_mul hg_le hg_le
      have h2' : 86461 * 86461 = 7475504521 := by norm_num
      omega
    have h9K : 9 * (K1.natAbs * K1.natAbs) = 9 * K1.natAbs * K1.natAbs := by ring
    omega
  have hq_lt : K1.natAbs / 289 < 150 := by omega
  have check_root : ∀ c : Nat, K1.natAbs % 289 = (c * g.natAbs) % 289 →
      raizLibre6M g.natAbs (g.natAbs * g.natAbs) c = true → False := by
    intro c hmod hrz
    dsimp [raizLibre6M] at hrz
    simp only [Bool.and_eq_true] at hrz
    set q := K1.natAbs / 289
    have hpar : parLibre6M g.natAbs (g.natAbs * g.natAbs) ((c * g.natAbs) % 289) q = true := by
      by_cases hq1 : q < 50
      · exact allRange_sound 50 0 _ hrz.1.1 q (by omega) hq1
      by_cases hq2 : q < 100
      · exact allRange_sound 50 50 _ hrz.1.2 q (by omega) hq2
      exact allRange_sound 50 100 _ hrz.2 q (by omega) (by omega)
    have hk_eq : (c * g.natAbs) % 289 + 289 * q = K1.natAbs := by omega
    dsimp [parLibre6M] at hpar
    rw [hk_eq] at hpar
    have hqr : pasaQR6M (g.natAbs * g.natAbs - 9 * K1.natAbs * K1.natAbs) = true := by
      rw [hL2_eq]; exact pasaQR6M_sq L1.natAbs
    have hn_pos : N_star.toNat ≠ 0 := by omega
    have hn_le : ¬ (6034536 < N_star.toNat) := by omega
    have hgcd1 : Nat.gcd g.natAbs N_star.toNat = 1 := hcop_gN.gcd_eq_one
    have hnot_lt : ¬ (g.natAbs * g.natAbs < 9 * K1.natAbs * K1.natAbs) := by omega
    simp [hnot_lt, hqr, hN_eq, hn_pos, hn_le, hfilt, hgcd1] at hpar
  rcases hor with h61 | h228
  · exact check_root 61 h61 hg_libre.1
  · exact check_root 228 h228 hg_libre.2

/--
Teorema Maestro integrado del Teorema #981 (`f1_14`):
Reúne el certificado booleano `f1_14`, la fórmula cerrada y simetría alrededor de `j = 144`,
la sonidez de la criba `pasaQR6M`, la reducción `mod 289` y el cierre diofántico completo
del bloque `140 ≤ j < 150`.
-/
theorem teorema_981_maestro :
    f1Libre 140 10 = true ∧
    (∀ d : ℤ, 2 * (144 + d) ^ 2 + 2 * (144 + d) + 41761 = 289 ^ 2 + 2 * 289 * d + 2 * d ^ 2) ∧
    (∀ L : ℕ, pasaQR6M (L * L) = true) ∧
    (∀ j : ℕ, 140 ≤ j → j < 150 →
      ∀ N_star g K1 L1 : ℤ,
        1 ≤ N_star → N_star ≤ 6034536 →
        pasaFiltrosN854 N_star.toNat = true →
        Nat.Coprime g.natAbs N_star.toNat →
        ¬ (17 : ℤ) ∣ g →
        g.natAbs = (83521 + (2 * j + 1) * (2 * j + 1)) / 2 →
        K1 ^ 2 + L1 ^ 2 = 289 * N_star →
        9 * K1 ^ 2 + L1 ^ 2 = g ^ 2 → False) := by
  refine ⟨f1_14, formula_cerrada_y_simetria_f1_14.2.2.2.1, pasaQR6M_sq, ?_⟩
  intro j hj1 hj2 N_star g K1 L1 hN1 hN2 hfilt hcop hg17 hgj h1 h2
  exact cierre_diofantino_bloque_f1_14 j hj1 hj2 N_star g K1 L1 hN1 hN2 hfilt hcop hg17 hgj h1 h2

#print axioms f1_14
#print axioms formula_cerrada_y_simetria_f1_14
#print axioms pasaQR6M_sq
#print axioms allRange_sound
#print axioms reduccion_mod289_raices_61_228
#print axioms cierre_diofantino_bloque_f1_14
#print axioms teorema_981_maestro

end CuadradosMagicos3x3.Teorema981
