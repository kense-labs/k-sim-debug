---- MODULE Contract ----
\* sync: a4fafbfe120715951f11f9dabd3d1e36c02f241a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a4fafbf
\* anchor accepted: verification/model.k:5@a4fafbf
\* anchor post: verification/model.k:5@a4fafbf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,6}
Observed == {3,4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a4fafbf
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
