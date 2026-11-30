# Test Queries and Results — `healthcare.pl`

Executed in **SWI-Prolog (version 10.0.2, x64-win64)** against [`../03_Prolog_Implementation/healthcare.pl`](../03_Prolog_Implementation/healthcare.pl).

---

## 1. Check Booking Eligibility (`books/2`)
```prolog
?- books(mary, peter).
true.

?- books(james, joy).
false.
```
**Explanation:** `mary` needs a consultation and `peter` is available, so `books(mary, peter)` succeeds. `joy` is not marked `available/1`, so `books(james, joy)` returns `false`.

---

## 2. Check Consultation Need & Registration
```prolog
?- needsConsultation(james).
true.

?- registered(john, center).
false.
```
**Explanation:** `james` requires a consultation (`true`), whereas `john` is not defined in the knowledge base (`false`).

---

## 3. Check Doctor Acceptance (`accept/1`)
```prolog
?- accept(olive).
true.
```
**Explanation:** `olive` is a doctor and is available, so `accept(olive)` succeeds.

---

## 4. Check Consultation Delays (`delayed/1`)
```prolog
?- delayed(nick).
true.

?- delayed(james).
true.
```
**Explanation:** Both `nick` and `james` need consultations and are registered at `center`, which is marked `overcrowded(center)`.

---

## 5. Find All Possible Bookings (`books(X, Y)`)
```prolog
?- books(X, Y).
X = mary, Y = olive ;
X = mary, Y = peter ;
X = mary, Y = olive ;
X = james, Y = peter ;
X = james, Y = olive ;
X = nick, Y = peter ;
X = nick, Y = olive.
```
**Explanation:** Returns all valid `(Patient, Doctor)` booking pairs (`mary -> olive` appears twice because `books(mary, olive)` is also asserted as a fact alongside the `books/2` rule).
