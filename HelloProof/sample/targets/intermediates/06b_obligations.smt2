; storage_comma_space — storage for ", " is exactly its logical length 2 plus one terminator byte (3 = 2 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_LIA)
(declare-const storage_comma_space Bool)
(assert (= storage_comma_space (= 3 (+ 2 1))))
(assert (not storage_comma_space))
(check-sat)
(reset)

; view_comma_space — the view handed to write() for ", " is exactly 2 bytes and strictly inside its 3-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_LIA)
(declare-const view_comma_space Bool)
(assert (= view_comma_space (and (= 2 2) (< 2 3))))
(assert (not view_comma_space))
(check-sat)
(reset)

; sentinel_comma_space — the final storage byte of ", " is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:33
(set-logic QF_BV)
(declare-const sentinel_comma_space Bool)
(assert (= sentinel_comma_space (= #x00 #x00)))
(assert (not sentinel_comma_space))
(check-sat)
(reset)

; storage_bang — storage for "!" is exactly its logical length 1 plus one terminator byte (2 = 1 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_LIA)
(declare-const storage_bang Bool)
(assert (= storage_bang (= 2 (+ 1 1))))
(assert (not storage_bang))
(check-sat)
(reset)

; view_bang — the view handed to write() for "!" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_LIA)
(declare-const view_bang Bool)
(assert (= view_bang (and (= 1 1) (< 1 2))))
(assert (not view_bang))
(check-sat)
(reset)

; sentinel_bang — the final storage byte of "!" is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:12:41
(set-logic QF_BV)
(declare-const sentinel_bang Bool)
(assert (= sentinel_bang (= #x00 #x00)))
(assert (not sentinel_bang))
(check-sat)
(reset)

; storage_hello — storage for "Hello" is exactly its logical length 5 plus one terminator byte (6 = 5 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_LIA)
(declare-const storage_hello Bool)
(assert (= storage_hello (= 6 (+ 5 1))))
(assert (not storage_hello))
(check-sat)
(reset)

; view_hello — the view handed to write() for "Hello" is exactly 5 bytes and strictly inside its 6-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_LIA)
(declare-const view_hello Bool)
(assert (= view_hello (and (= 5 5) (< 5 6))))
(assert (not view_hello))
(check-sat)
(reset)

; sentinel_hello — the final storage byte of "Hello" is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:15:25
(set-logic QF_BV)
(declare-const sentinel_hello Bool)
(assert (= sentinel_hello (= #x00 #x00)))
(assert (not sentinel_hello))
(check-sat)
(reset)

; storage_enter_your_name — storage for "Enter your name: " is exactly its logical length 17 plus one terminator byte (18 = 17 + 1)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_LIA)
(declare-const storage_enter_your_name Bool)
(assert (= storage_enter_your_name (= 18 (+ 17 1))))
(assert (not storage_enter_your_name))
(check-sat)
(reset)

; view_enter_your_name — the view handed to write() for "Enter your name: " is exactly 17 bytes and strictly inside its 18-byte storage (the terminator is never written)
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_LIA)
(declare-const view_enter_your_name Bool)
(assert (= view_enter_your_name (and (= 17 17) (< 17 18))))
(assert (not view_enter_your_name))
(check-sat)
(reset)

; sentinel_enter_your_name — the final storage byte of "Enter your name: " is the 0x00 terminator
; born at: /home/hhh/repos/ship-of-theseus/HelloProof/sample/HelloWorld.clef:19:18
(set-logic QF_BV)
(declare-const sentinel_enter_your_name Bool)
(assert (= sentinel_enter_your_name (= #x00 #x00)))
(assert (not sentinel_enter_your_name))
(check-sat)
(reset)

; layout_user_strings — the 4 user string storages, laid out consecutively, occupy pairwise-disjoint ranges spanning exactly 29 bytes
; born at: HelloWorld.clef (all reachable string literals)
(set-logic QF_LIA)
(declare-const layout_user_strings Bool)
(declare-const b0 Int)
(declare-const b1 Int)
(declare-const b2 Int)
(declare-const b3 Int)
(assert (>= b0 0))
(assert (= b1 (+ b0 3)))
(assert (= b2 (+ b1 2)))
(assert (= b3 (+ b2 6)))
(assert (= layout_user_strings (and (or (<= (+ b0 3) b1) (<= (+ b1 2) b0)) (or (<= (+ b0 3) b2) (<= (+ b2 6) b0)) (or (<= (+ b0 3) b3) (<= (+ b3 18) b0)) (or (<= (+ b1 2) b2) (<= (+ b2 6) b1)) (or (<= (+ b1 2) b3) (<= (+ b3 18) b1)) (or (<= (+ b2 6) b3) (<= (+ b3 18) b2)) (= (+ b3 18) (+ b0 29)))))
(assert (not layout_user_strings))
(check-sat)
(reset)
