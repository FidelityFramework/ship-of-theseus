module HelloWorld

open FStar.String

(* The program. Inference works here, as in F#. *)
let greet prefix name = prefix ^ ", " ^ name ^ "!"

let helloGreeter = greet "Hello"

(* storage_hello (CWE-131) *)
let storage_ok len storage = storage = len + 1

(* sentinel_hello (CWE-170) *)
let rec last_byte (bytes: list int) =
  match bytes with
  | [] -> None
  | [b] -> Some b
  | _ :: t -> last_byte t

let terminated bytes = last_byte bytes = Some 0

(* view_hello (CWE-787) *)
val write_view : len:nat -> storage:nat{storage_ok len storage}
  -> view:nat{view = len /\ view < storage} -> unit
let write_view _ _ _ = ()

(* read_bound (CWE-120) *)
type read_result = r:nat{1 <= r /\ r <= 1024}

(* read_copy_bound (CWE-120, CWE-787) *)
val trim : read_result -> n:nat{n <= 1023}
let trim r = r - 1
