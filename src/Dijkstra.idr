module Dijkstra

data Path:
  {vertex: Type} ->
  (edge: vertex -> vertex -> Type) ->
  (source: vertex) ->
  (destination: vertex) ->
  Type
  where
  -- Base case: A path from 'v' to 'v' (empty).
  -- Note: 'edge' is here so the type matches, even if it's not used in this case.
  EmptyPath: (v: vertex) -> Path edge v v

  -- Inductive case:
  -- If we have a path from 'a' to 'b',
  -- and an edge exists from 'b' to 'c',
  -- we now have a path from 'a' to 'c'.
  AddEdgeToPath:
    {middle: vertex} -> 
    (p: Path edge source middle) -> 
    (e: edge middle destination) -> 
    Path edge source destination
