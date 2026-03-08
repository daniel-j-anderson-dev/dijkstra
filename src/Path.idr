module Path

import Graph

import Data.Nat

||| The definition of a path between a start vertex and a end vertex
public export
data Path :
  {vertex : Type} ->
  (edge   : vertex -> vertex -> Type) ->
  (start  : vertex) ->
  (end    : vertex) ->
  Type
  where
  ||| Reflexive case: A path from 'v' to 'v' (empty).
  ||| Note: 'edge' is here so the type matches, even if it's not used in this case.
  EmptyPath :
    (v : vertex) ->
    Path edge v v

  ||| Transitive case:
  ||| If   we have a  path from 'a' to 'b',
  ||| and  we have an edge from 'b' to 'c',
  ||| then we have a  path from 'a' to 'c'.
  AddEdgeToPath :
    {a, b, c   : vertex} ->
    {edge      : vertex -> vertex -> Type } ->
    (remaining : Path edge a b) -> 
    (current   :      edge b c) ->
                 Path edge a c

public export
totalWeight:
  (graph : Graph edge) ->
  (path  : Path edge start end) ->
  Nat
totalWeight graph (EmptyPath v) = 0
totalWeight graph (AddEdgeToPath remaining current) = totalWeight graph remaining + weight graph current

-- a proposition that a path is shorter than every other path
public export
IsShortest :
  {vertex     : Type} ->
  {start, end : vertex} ->
  {edge       : vertex -> vertex -> Type} ->
  (graph      : Graph edge) ->
  (path       : Path edge start end) ->
  Type
IsShortest graph path = (otherPath: Path edge start end) -> totalWeight graph path `LTE` totalWeight graph otherPath 

-- A dependant pair containing a path and proof that path is the shortest
public export
Shortest :
  {vertex     : Type} ->
  {edge       : vertex -> vertex -> Type} ->
  (graph : Graph edge) ->
  (start, end : vertex) ->
  Type
Shortest graph start end = (p : Path edge start end ** IsShortest graph p)
