open Graph
open Tools


let find_path g id_s id_p =

  let out_arcs_without_0 g target =
    List.fold_left (fun acu x -> if x.lbl = 0 then acu else x :: acu) [] (out_arcs g target) 
  in

  let rec path_finding g arcs node_visited =
    match arcs with
    | [] -> None
    | x :: rest when (List.mem x.tgt node_visited) -> path_finding g rest node_visited
    | x :: _ when x.tgt = id_p -> Some (x :: [])
    | x :: rest ->
      match (path_finding g (out_arcs_without_0 g x.tgt) (x.src :: node_visited)) with
      | None -> path_finding g rest (x.tgt :: node_visited)
      | Some y -> Some (x :: y)
  in

  path_finding g (out_arcs_without_0 g id_s) [] 
;;

(*trouve min d'un chemin*)
let rec min_on_path = function
  | [] -> max_int
  | {src = _;tgt = _;lbl = x}::rest -> min x (min_on_path rest)

(*creer un chemin avec un coup constant mini*)
let rec path_mini x = function
  | [] -> []
  | a::rest -> {a with lbl = x}::(path_mini x rest)
  

(* modifier le graphe double fleche en fonction du chemin et du coup trouver*)
let rec modife_graphe g = function 
  | [] -> g
  | {src = x;tgt = y;lbl = z}::rest -> modife_graphe (add_arc (add_arc g y x (z)) x y (-z)) rest

(*
let ford_fulkerson g x y = 
  let rec temp_ford_fulkerson g x y =
    match find_path g x y with
      | None -> g
      | Some l -> temp_ford_fulkerson (modife_graphe g (path_mini (min_on_path l) l)) x y 
  in
  
  let g2 = temp_ford_fulkerson g x y in

  let temp accu x = 
    Printf.printf "etape inter %d %d %d \n" x.src x.tgt x.lbl;
    match find_arc g2 x.tgt x.src with
      | None -> accu
      | Some y -> add_arc accu x.src x.tgt y.lbl 
  in
  
  e_fold g temp (clone_nodes g)


let ford_fulkerson_string g x y = 
  let g2 = ford_fulkerson g x y in

  let temp accu x = 
    match find_arc g x.src x.tgt with
      | None -> accu
      | Some y -> new_arc accu {src = x.src; tgt = x.tgt ; lbl = (string_of_int x.lbl ^ "/" ^ string_of_int y.lbl)}   
  in
  
  e_fold g2 temp (clone_nodes (gmap g string_of_int))
*)


let rec ford_fulkerson g x y = 
  match find_path g x y with
      | None -> g
      | Some l -> Printf.printf "etape inter %d %d %d \n" (List.hd l).src (List.hd l).tgt (List.hd l).lbl ;ford_fulkerson (modife_graphe g (path_mini (min_on_path l) l)) x y


