namespace PolygonDissection.ExteriorPortWords.Search

def indexRow (known seeds : List (Nat × Nat)) (edges : List ((Nat × Nat) × (Nat × Nat)))
    (i : Nat) (row : List Nat) := row.all fun k =>
  known.contains (i,k) || (seeds.contains (i,k) || edges.any fun e => e.1==(i,k) && seeds.contains e.2)

end PolygonDissection.ExteriorPortWords.Search
