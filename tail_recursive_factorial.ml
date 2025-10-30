(* Tail-recursive factorial function *)
let factorial n =
  let rec factorial_aux n acc =
    if n <= 1 then acc
    else factorial_aux (n - 1) (n * acc)
  in
  factorial_aux n 1

(* Example usage *)
let () =
  print_int (factorial 5);  (* Should print 120 *)
  print_newline ()