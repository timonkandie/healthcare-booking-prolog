# Test Queries and Results — `Medical_Access.pl`

Executed in **SWI-Prolog (version 10.0.2, x64-win64)** against [`../03_Prolog_Implementation/Medical_Access.pl`](../03_Prolog_Implementation/Medical_Access.pl).

---

## 1. List All Residents
```prolog
?- resident(WHO).
WHO = finn ;
WHO = timon ;
WHO = onesmus ;
WHO = marion ;
WHO = lazurus ;
WHO = kandie ;
WHO = tenai.
```
**Explanation:** Returns all seven residents defined in the knowledge base.

---

## 2. Residents Requiring Medical Consultation
```prolog
?- medicalConsultation(X).
X = tenai ;
X = kandie ;
X = onesmus.
```
**Explanation:** Identifies the three residents who require medical consultation.

---

## 3. Residents Requiring Professional Advice
```prolog
?- professionalAdvice(X).
X = lazurus ;
X = marion ;
X = onesmus.
```
**Explanation:** Identifies the three residents who require professional advice.

---

## 4. Residents with Either Problem (`problem/1`)
```prolog
?- problem(X).
X = onesmus ;
X = onesmus ;
X = marion ;
X = lazurus ;
X = kandie ;
X = tenai ;
false.
```
**Explanation:** `onesmus` appears twice because he satisfies both branches of the disjunction `(medicalConsultation(X); professionalAdvice(X))`. `finn` and `timon` do not appear because neither condition holds for them.

---

## 5. Residents with Both Problems (`bothProblems/1`)
```prolog
?- bothProblems(X).
X = onesmus ;
false.
```
**Explanation:** Only `onesmus` satisfies both `medicalConsultation(X)` and `professionalAdvice(X)`.
