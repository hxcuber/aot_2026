def Not' a := a -> Empty

def puzzle1 : α -> Not' (Not' α) := fun a => fun f => f a

-- puzzle2 cannot be implemented
def puzzle2 : Not' (Not' α) -> α := fun nna => sorry

def puzzle3 : Not' (Not' (Not' α)) -> Not' α := fun f => fun a => f (puzzle1 a)

-- Easier to look at puzzle2 as
-- def puzzle2 : ((α -> Void) -> Void) -> α
-- Intuitively we can't implement puzzle2 because there's no way to construct a
-- term of type α if we aren't given it as input

-- ===== Feedback =====
-- puzzle1 and puzzle3 are correct. The gap is in puzzle2: "can't build an α from nothing" is
-- an intuition, not a proof. For α := Unit you CAN build one, so the claim is about ALL α.
-- The exercises below are how you turn the intuition into an argument.

-- Exercise 1: when DOES puzzle2 work? Fill in (hint: case-split on the Sum, then ask what each branch gives you).
def dne_of_dec : Sum α (Not' α) -> (Not' (Not' α) -> α) :=
  fun sana =>
    fun nna =>
      match sana with
      | Sum.inl a => a
      | Sum.inr na => nomatch nna na

-- Exercise 2: show that excluded middle can't be refuted, for any α
def nn_lem : Not' (Not' (Sum α (Not' α))) :=
  fun nsana => nsana (Sum.inr (fun a => nsana (Sum.inl a)))

-- Exercise 3: show that a general puzzle2 would give you excluded middle for every type
def lem_of_puzzle2 (p2 : ∀ β : Type, Not' (Not' β) -> β) : ∀ α : Type, Sum α (Not' α) :=
  fun t => p2 (Sum t (Not' t)) nn_lem

-- Exercise 4 (written): what would a program of type ∀ α, Sum α (Not' α) have to decide, e.g. if α is "this Turing machine halts"?
-- The halting problem is the obvious answer, but i don't get how Sum α (Not' α) "decides" anything?

-- Exercise 5 (written): nn_lem exists, so why doesn't that hand you Sum α (Not' α) itself?

-- Not really sure how to explain it, i know that constructive logics rely on
-- having a proof as the sole source of truth for a proposition, and that the
-- law of excluded middle and double negation does not apply, but i don't really
-- exactly understand the mechanics behind it
