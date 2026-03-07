module Path

import Graph

||| The definition of a path between a source vertex and a destination vertex
||| @ vertex The Type of vertexes in that graph this `Path` exists in
||| @ edge The definition of the graph that this `Path` exists in. 
public export
data Path:
  {vertex: Type} ->
  (edge: vertex -> vertex -> Type) ->
  (source: vertex) ->
  (destination: vertex) ->
  Type
  where
  ||| Base case: A path from 'v' to 'v' (empty).
  ||| Note: 'edge' is here so the type matches, even if it's not used in this case.
  EmptyPath: (v: vertex) -> Path edge v v

  ||| Inductive case:
  ||| If we have a path from 'a' to 'b',
  ||| and an edge exists from 'b' to 'c',
  ||| we now have a path from 'a' to 'c'.
  AddEdgeToPath:
    {middle: vertex} -> 
    (path: Path edge source middle) -> 
    (newEdge: edge middle destination) -> 
    Path edge source destination
