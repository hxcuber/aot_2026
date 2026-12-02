def Not' a := a -> Empty

def puzzle1 : α -> Not' (Not' α) := fun a => fun f => f a

-- puzzle2 cannot be implemented
def puzzle2 : Not' (Not' α) -> α := sorry

def puzzle3 : Not' (Not' (Not' α)) -> Not' α := fun f => fun a => f (puzzle1 a)

-- Easier to look at puzzle2 as
-- def puzzle2 : ((α -> Void) -> Void) -> α
-- Intuitively we can't implement puzzle2 because there's no way to construct a
-- term of type α if we aren't given it as input

-- Not really sure how to explain it, i know that constructive logics rely on
-- having a proof as the sole source of truth for a proposition, and that the
-- law of excluded middle and double negation does not apply, but i don't really
-- exactly understand the mechanics behind it
