---- MODULE Contract ----
\* sync: 408aabae22bf130c0dbecb0858e2e97fd9dfa486
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@408aaba
\* anchor accepted: verification/model.k:5@408aaba
\* anchor post: verification/model.k:5@408aaba
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,9,10,11,12}
Observed == {3,4,5,6,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@408aaba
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
