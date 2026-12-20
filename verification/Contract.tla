---- MODULE Contract ----
\* sync: cf0e77842ba1720f79ecaad64b6da11958ff0c5d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@cf0e778
\* anchor accepted: verification/model.k:5@cf0e778
\* anchor post: verification/model.k:5@cf0e778
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5}
Observed == {3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@cf0e778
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
