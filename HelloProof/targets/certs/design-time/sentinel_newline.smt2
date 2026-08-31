; sentinel_newline: the final storage byte of "\n" is the 0x00 terminator
; origin: /home/hhh/repos/Fidelity.Platform/CPU/Linux/x86_64/Console.clef:34:29
(set-logic QF_BV)
(declare-const sentinel_newline Bool)
(assert (= sentinel_newline (= #x00 #x00)))
(assert (not sentinel_newline))
(check-sat)
