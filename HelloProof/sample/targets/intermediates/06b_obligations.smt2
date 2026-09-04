; capacity_positive_consolereadln: buffer consoleReadln declares a positive capacity (1024 > 0)
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const capacity_positive_consolereadln Bool)
(assert (= capacity_positive_consolereadln (> 1024 0)))
(assert (not capacity_positive_consolereadln))
(check-sat)
(reset)

; capacity_consolereadln: buffer consoleReadln declares capacity 1024, at most the capacity 4096 of its space arena
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const capacity_consolereadln Bool)
(assert (= capacity_consolereadln (<= 1024 4096)))
(assert (not capacity_consolereadln))
(check-sat)
(reset)

; input_bound_consolereadln: the count handed to the reader of consoleReadln is its declared capacity (1024), so the reader writes at most the allocation the same declaration sizes (1024)
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const input_bound_consolereadln Bool)
(assert (= input_bound_consolereadln (<= 1024 1024)))
(assert (not input_bound_consolereadln))
(check-sat)
(reset)

; input_copy_bound_consolereadln: for any successful read of r bytes into consoleReadln (1 <= r <= 1024), the trimmed copy of r - 1 bytes is within 1023 bytes
; origin: cpu-linux-x86_64:consoleReadln
(set-logic QF_LIA)
(declare-const input_copy_bound_consolereadln Bool)
(declare-const r Int)
(assert (>= r 1))
(assert (<= r 1024))
(assert (= input_copy_bound_consolereadln (<= (- r 1) 1023)))
(assert (not input_copy_bound_consolereadln))
(check-sat)
(reset)

; storage_comma_space: storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
(set-logic QF_LIA)
(declare-const storage_comma_space Bool)
(assert (= storage_comma_space (= 3 (+ 2 1))))
(assert (not storage_comma_space))
(check-sat)
(reset)

; view_comma_space: the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
(set-logic QF_LIA)
(declare-const view_comma_space Bool)
(assert (= view_comma_space (and (= 2 2) (< 2 3))))
(assert (not view_comma_space))
(check-sat)
(reset)

; sentinel_comma_space: the final storage byte of ", " is the 0x00 terminator
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:33
(set-logic QF_BV)
(declare-const sentinel_comma_space Bool)
(assert (= sentinel_comma_space (= #x00 #x00)))
(assert (not sentinel_comma_space))
(check-sat)
(reset)

; storage_bang: storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
(set-logic QF_LIA)
(declare-const storage_bang Bool)
(assert (= storage_bang (= 2 (+ 1 1))))
(assert (not storage_bang))
(check-sat)
(reset)

; view_bang: the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
(set-logic QF_LIA)
(declare-const view_bang Bool)
(assert (= view_bang (and (= 1 1) (< 1 2))))
(assert (not view_bang))
(check-sat)
(reset)

; sentinel_bang: the final storage byte of "!" is the 0x00 terminator
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:41
(set-logic QF_BV)
(declare-const sentinel_bang Bool)
(assert (= sentinel_bang (= #x00 #x00)))
(assert (not sentinel_bang))
(check-sat)
(reset)

; storage_hello: storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
(set-logic QF_LIA)
(declare-const storage_hello Bool)
(assert (= storage_hello (= 6 (+ 5 1))))
(assert (not storage_hello))
(check-sat)
(reset)

; view_hello: the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
(set-logic QF_LIA)
(declare-const view_hello Bool)
(assert (= view_hello (and (= 5 5) (< 5 6))))
(assert (not view_hello))
(check-sat)
(reset)

; sentinel_hello: the final storage byte of "Hello" is the 0x00 terminator
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:9:25
(set-logic QF_BV)
(declare-const sentinel_hello Bool)
(assert (= sentinel_hello (= #x00 #x00)))
(assert (not sentinel_hello))
(check-sat)
(reset)

; storage_enter_your_name: storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
(set-logic QF_LIA)
(declare-const storage_enter_your_name Bool)
(assert (= storage_enter_your_name (= 18 (+ 17 1))))
(assert (not storage_enter_your_name))
(check-sat)
(reset)

; view_enter_your_name: the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
(set-logic QF_LIA)
(declare-const view_enter_your_name Bool)
(assert (= view_enter_your_name (and (= 17 17) (< 17 18))))
(assert (not view_enter_your_name))
(check-sat)
(reset)

; sentinel_enter_your_name: the final storage byte of "Enter your name: " is the 0x00 terminator
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:13:18
(set-logic QF_BV)
(declare-const sentinel_enter_your_name Bool)
(assert (= sentinel_enter_your_name (= #x00 #x00)))
(assert (not sentinel_enter_your_name))
(check-sat)
(reset)

; storage_newline: storage for "\n" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_LIA)
(declare-const storage_newline Bool)
(assert (= storage_newline (= 2 (+ 1 1))))
(assert (not storage_newline))
(check-sat)
(reset)

; view_newline: the view handed to write() for "\n" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_LIA)
(declare-const view_newline Bool)
(assert (= view_newline (and (= 1 1) (< 1 2))))
(assert (not view_newline))
(check-sat)
(reset)

; sentinel_newline: the final storage byte of "\n" is the 0x00 terminator
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_BV)
(declare-const sentinel_newline Bool)
(assert (= sentinel_newline (= #x00 #x00)))
(assert (not sentinel_newline))
(check-sat)
(reset)

; layout_user_strings: the 5 reachable string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 31 bytes, within the 4096-byte capacity of the declared space rodata
; origin: cpu-linux-x86_64:rodata
(set-logic QF_LIA)
(declare-const layout_user_strings Bool)
(declare-const b0 Int)
(declare-const b1 Int)
(declare-const b2 Int)
(declare-const b3 Int)
(declare-const b4 Int)
(assert (>= b0 0))
(assert (= b1 (+ b0 3)))
(assert (= b2 (+ b1 2)))
(assert (= b3 (+ b2 6)))
(assert (= b4 (+ b3 18)))
(assert (= layout_user_strings (and (or (<= (+ b0 3) b1) (<= (+ b1 2) b0)) (or (<= (+ b0 3) b2) (<= (+ b2 6) b0)) (or (<= (+ b0 3) b3) (<= (+ b3 18) b0)) (or (<= (+ b0 3) b4) (<= (+ b4 2) b0)) (or (<= (+ b1 2) b2) (<= (+ b2 6) b1)) (or (<= (+ b1 2) b3) (<= (+ b3 18) b1)) (or (<= (+ b1 2) b4) (<= (+ b4 2) b1)) (or (<= (+ b2 6) b3) (<= (+ b3 18) b2)) (or (<= (+ b2 6) b4) (<= (+ b4 2) b2)) (or (<= (+ b3 18) b4) (<= (+ b4 2) b3)) (= (+ b4 2) (+ b0 31)) (<= 31 4096))))
(assert (not layout_user_strings))
(check-sat)
(reset)

; concat_comma_space: for ANY operand lengths a, b >= 0, with b = 2 (", "), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
(set-logic QF_LIA)
(declare-const concat_comma_space Bool)
(declare-const len_l Int)
(declare-const len_r Int)
(declare-const alloc Int)
(assert (>= len_l 0))
(assert (>= len_r 0))
(assert (= len_r 2))
(assert (= alloc (+ len_l len_r)))
(assert (= concat_comma_space (and (<= len_l alloc) (<= (+ len_l len_r) alloc))))
(assert (not concat_comma_space))
(check-sat)
(reset)

; concat_dynamic: for ANY operand lengths a, b >= 0, the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
(set-logic QF_LIA)
(declare-const concat_dynamic Bool)
(declare-const len_l Int)
(declare-const len_r Int)
(declare-const alloc Int)
(assert (>= len_l 0))
(assert (>= len_r 0))
(assert (= alloc (+ len_l len_r)))
(assert (= concat_dynamic (and (<= len_l alloc) (<= (+ len_l len_r) alloc))))
(assert (not concat_dynamic))
(check-sat)
(reset)

; concat_bang: for ANY operand lengths a, b >= 0, with b = 1 ("!"), the two copy windows of this concatenation ([0,a) then [a,a+b)) lie within its (a+b)-byte allocation: a symbolic theorem over all runs, not a constant check
; origin: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:7:24
(set-logic QF_LIA)
(declare-const concat_bang Bool)
(declare-const len_l Int)
(declare-const len_r Int)
(declare-const alloc Int)
(assert (>= len_l 0))
(assert (>= len_r 0))
(assert (= len_r 1))
(assert (= alloc (+ len_l len_r)))
(assert (= concat_bang (and (<= len_l alloc) (<= (+ len_l len_r) alloc))))
(assert (not concat_bang))
(check-sat)
(reset)
