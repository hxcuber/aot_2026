def puzzle {γ : Type _} : (Sum α β -> γ) -> ((α -> γ) × (β -> γ)) :=
  fun f => (fun a => f (Sum.inl a), fun b => f (Sum.inr b))

def puzzle' {γ : Type _} : ((α -> γ) × (β -> γ)) -> (Sum α β -> γ) :=
  fun (fa, fb) => fun sab =>
  match sab with
  | Sum.inl a => fa a
  | Sum.inr b => fb b
