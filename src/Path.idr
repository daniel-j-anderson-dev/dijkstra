module Path

import Graph

||| The definition of a path between a source vertex and a destination vertex
public export
data Path: (vertex -> vertex -> Type) -> vertex -> vertex -> Type where
  ||| Base case: A path from 'v' to 'v' (empty).
  ||| Note: 'edge' is here so the type matches, even if it's not used in this case.
  EmptyPath: (v: vertex) -> Path edge v v

  ||| Inductive case:
  ||| If we have a path from 'a' to 'b',
  ||| and an edge exists from 'b' to 'c',
  ||| we now have a path from 'a' to 'c'.
  AddEdgeToPath:
    {source, destination, middle: vertex} ->
    {edge: vertex -> vertex -> Type } ->
    (path: Path edge source middle) -> 
    (nextEdge: edge middle destination) ->
    Path edge source destination

public export
totalWeight: Graph edge -> Path edge source destination -> Nat
totalWeight graph (EmptyPath v) = 0
totalWeight graph (AddEdgeToPath remainingPath nextEdge) = (totalWeight graph remainingPath) + (weight graph nextEdge)
