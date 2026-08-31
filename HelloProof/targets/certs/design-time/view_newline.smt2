; view_newline: the view handed to write() for "\n" is exactly 1 bytes and strictly inside its 2-byte storage (the terminator is never written)
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_LIA)
(declare-const view_newline Bool)
(assert (= view_newline (and (= 1 1) (< 1 2))))
(assert (not view_newline))
(check-sat)
