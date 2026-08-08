module HelloWorld

open FStar.String

let greet prefix name = prefix ^ ", " ^ name ^ "!"    (* The program. Inference works here, as in F#. *)

let helloGreeter = greet "Hello"

let storage_ok len storage = storage = len + 1       (* storage_hello (CWE-131) *) 

let rec last_byte (bytes: list int) =                (* sentinel_hello (CWE-170) *)
  match bytes with
  | [] -> None
  | [b] -> Some b
  | _ :: t -> last_byte t

let terminated bytes = last_byte bytes = Some 0

val write_view : len:nat -> storage:nat{storage_ok len storage}    (* view_hello (CWE-787) *)
  -> view:nat{view = len /\ view < storage} -> unit
let write_view _ _ _ = ()

type read_result = r:nat{1 <= r /\ r <= 1024}                     (* read_bound (CWE-120) *)

val trim : read_result -> n:nat{n <= 1023}           (* read_copy_bound (CWE-120, CWE-787) *)
let trim r = r - 1
