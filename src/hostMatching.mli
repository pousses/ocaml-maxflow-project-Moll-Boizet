(* Read a graph from a file hostMatching*)

open Graph

type path = string

(* Values are read as strings. *)
val from_file_HM: path -> string graph

