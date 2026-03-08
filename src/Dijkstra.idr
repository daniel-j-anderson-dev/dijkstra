module Dijkstra

import Graph
import Path

dijkstra : 
  {vertex: Type} ->
  {edge: vertex -> vertex -> Type} ->
  (graph: Graph edge) ->
  (start, end: vertex) ->
  Maybe (Path.Shortest graph start end)

