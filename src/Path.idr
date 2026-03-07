module Path

import Graph

||| The definition of a path between a source vertex and a destination vertex
public export
data Path: (vertex -> vertex -> Type) -> vertex -> vertex -> Type where
  ||| Reflexive case: A path from 'v' to 'v' (empty).
  ||| Note: 'edge' is here so the type matches, even if it's not used in this case.
  EmptyPath: (v: vertex) -> Path edge v v

  ||| Transitive case:
  ||| If   we have a  path from 'a' to 'b',
  ||| and  we have an edge from 'b' to 'c',
  ||| then we have a  path from 'a' to 'c'.
  AddEdgeToPath:
    {a, b, c: vertex} ->
    {edge: vertex -> vertex -> Type } ->
    Path edge a b -> 
         edge b c ->
    Path edge a c

public export
totalWeight: Graph edge -> Path edge source destination -> Nat
totalWeight graph (EmptyPath v) = 0
totalWeight graph (AddEdgeToPath remaining current) = totalWeight graph remaining + weight graph current
