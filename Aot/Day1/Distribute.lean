inductive Either (α : Type u) (β : Type v) : Type (max u v) where
  | left : α → Either α β
  | right : β → Either α β

def distribute (pair : (α × Either β γ)) : (Either (α × β) (α × γ)) :=
  match pair with
  | (a, Either.left b)  => Either.left (a, b)
  | (a, Either.right c) => Either.right (a, c)

def distribute'  (either : Either (α × β) (α × γ)) : ((α × Either β γ)) :=
  match either with
  | Either.left (a, b)  => (a, Either.left b)
  | Either.right (a, c) => (a, Either.right c)

theorem composition_is_id : (distribute' ∘ distribute) = @id (α × Either β γ) := by
  ext ⟨a, b | c⟩ <;> rfl
