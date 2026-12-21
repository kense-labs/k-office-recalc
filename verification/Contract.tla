---- MODULE Contract ----
\* sync: 772a92ba754f255307deb1926f8ee8a1c83f34a2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@772a92b
\* anchor accepted: verification/model.k:5@772a92b
\* anchor post: verification/model.k:5@772a92b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,18}
Observed == {2,4,6,8,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@772a92b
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
