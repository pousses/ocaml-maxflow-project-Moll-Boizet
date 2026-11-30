open Graph


(* Reads a line with a hacker. *)
let read_node _graph _line = ()
(* Reads a line with an hosts. *)
let read_arc _graph _line = ()

(* Reads a comment or fail. *)
let _read_comment graph line =
  try Scanf.sscanf line " %%" graph
  with _ ->
    Printf.printf "Unknown line:\n%s\n%!" line ;
    failwith "from_file"


let from_file_HM = ()

