module Graph

public export
record Graph
  {vertex : Type}
  (edge: vertex -> vertex -> Type) 
  where
  constructor NewGraph
  
  ||| returns a list all outgoing edges for a given start vertex.
  ||| each outgoing edge is a dependant tuple containing:
  ||| (
  |||   end vertex,
  |||   weight of edge between start and end,
  |||   proof of edge of edge between start and end
  ||| )
  outGoingEdges:
    (start: vertex) ->
    List (end: vertex ** (weight: Nat ** edge start end))

  ||| get the weight for a specific edge
  weight:
    {start, end: vertex} ->
    edge start end ->
    Nat

  ||| proof equality of vertexes is decidable
  decidableEquality:
    (u, v: vertex) ->
    Dec (u = v)
