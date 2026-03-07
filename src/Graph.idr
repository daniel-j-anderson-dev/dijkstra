module Graph

public export
record Graph
  {vertex: Type}
  (edge: vertex -> vertex -> Type)
  where
  constructor NewGraph
  
  ||| returns a list all outgoing edges for a given source vertex.
  ||| each outgoing edge is a dependant tuple containing:
  ||| (
  |||   destination vertex,
  |||   weight of edge between source and destination,
  |||   proof of edge of edge between source and destination
  ||| )
  outGoingEdges:
    (source: vertex) ->
    List (destination: vertex ** (weight: Nat ** edge source destination))

  ||| get the weight for a specific edge
  weight: {u, v: vertex} -> edge u v -> Nat

  ||| proof equality of vertexes is decidable
  decidableEquality: (u, v: vertex) -> Dec (u = v)
