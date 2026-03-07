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

record Graph
  {vertex: Type}
  (edge: vertex -> vertex -> Type)
  where
  constructor NewGraph
  
  -- returns a list all outgoing edges for a given source vertex.
  -- each outgoing edge is a dependant tuple containing:
  -- (
  --   destination vertex,
  --   weight of edge between source and destination,
  --   proof of edge of edge between source and destination
  -- )
  outGoingEdges:
    (source: vertex) ->
    List (destination: vertex ** (weight: Nat ** edge source destination))

  -- get the weight for a specific edge
  weight: {u, v: vertex} -> edge u v -> Nat

  -- proof equality of vertexes is decidable
  decidableEquality: (u, v: vertex) -> Dec (u = v)
