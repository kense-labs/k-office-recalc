---- MODULE Contract ----
\* sync: 0c5edc63cb973ae36e5d735c4d1f1030afbb7e45
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0c5edc6
\* anchor accepted: verification/model.k:5@0c5edc6
\* anchor post: verification/model.k:5@0c5edc6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,18}
Observed == {2,4,6,8,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0c5edc6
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
