# Implementation Explanation

## How `healthcare_booking_system.pl` Works

This document explains the structure and reasoning mechanism of [`healthcare_booking_system.pl`](healthcare_booking_system.pl) so that anyone reviewing the repository can follow how the Prolog program operates without having to infer its logic solely from raw code.

---

## 1. Purpose of Facts

In Prolog, **facts** represent unconditional truths about the problem domain. Our knowledge base defines five groups of facts:

1. **Entities:**
   - `patient(X)` declares residents who are patients in the system (`mary`, `james`, `nick`, `alice`, `brian`, `grace`).
   - `doctor(X)` declares medical doctors (`dr_olive`, `dr_peter`, `dr_joy`, `dr_kim`).
   - `clinic(X)` declares local clinics (`city_clinic`, `community_health`, `wellness_center`).
2. **Consultation Needs:** `needsConsultation(X)` states which patients currently need a medical consultation (`alice` is intentionally omitted to test negative booking behavior).
3. **Doctor Availability:** `available(X)` states which doctors are currently available (`dr_joy` is intentionally omitted to test unavailability).
4. **Clinic Registration:** `registered(X, Y)` links each patient `X` to the clinic `Y` where they are registered.
5. **Overcrowding Status:** `overcrowded(X)` identifies clinics currently operating beyond normal capacity (`city_clinic`).

---

## 2. Purpose of Rules

**Rules** define conditional knowledge using the `:-` operator (read as *"if"*). A rule head is true whenever all goals in its body are satisfied.

### How the Booking Rule (`books/2`) Works
```prolog
books(X, Y) :-
    patient(X),
    needsConsultation(X),
    doctor(Y),
    available(Y).
```
- The comma `,` represents logical conjunction (`AND`).
- For `books(X, Y)` to succeed, Prolog must prove four sub-goals: `X` is a patient, `X` needs a consultation, `Y` is a doctor, and `Y` is available.
- If a patient does not need a consultation (such as `alice`), `needsConsultation(alice)` fails, so `books(alice, Y)` returns `false`.
- Similarly, if a doctor is not available (such as `dr_joy`), `available(dr_joy)` fails.

### How the Acceptance Rule (`accept/1`) and Unavailability Rule (`unavailable/1`) Work
```prolog
accept(X) :-
    doctor(X),
    available(X).

unavailable(X) :-
    doctor(X),
    \+ available(X).
```
- `accept(X)` succeeds when `X` is a doctor and is available.
- `unavailable(X)` uses `\+` (**negation as failure**), which succeeds when `available(X)` cannot be proven from the knowledge base.

### How the Delay Rule (`delayed/1`) and Unaffected Rule (`unaffected/1`) Work
```prolog
delayed(X) :-
    needsConsultation(X),
    registered(X, Y),
    overcrowded(Y).

unaffected(X) :-
    patient(X),
    needsConsultation(X),
    \+ delayed(X).
```
- `delayed(X)` links the two parts of the problem: it checks whether patient `X` needs a consultation, finds the clinic `Y` where `X` is registered, and checks whether `Y` is `overcrowded`.
- `Y` is an existentially quantified variable in the rule body — Prolog automatically searches for any clinic `Y` satisfying both `registered(X, Y)` and `overcrowded(Y)`.
- `unaffected(X)` identifies patients who need a consultation but whose registered clinic is not overcrowded (`\+ delayed(X)`).

---

## 3. How Prolog Evaluates Queries

When a user enters a query such as `?- delayed(P).`:

1. **Unification:** Prolog matches `delayed(P)` with the rule head `delayed(X)`, binding `P` to `X`.
2. **Top-to-Bottom Search:** Prolog evaluates the body goals from left to right:
   - First it finds a `needsConsultation(X)` fact (e.g., `X = mary`).
   - Next it checks `registered(mary, Y)`, finding `Y = city_clinic`.
   - Next it checks `overcrowded(city_clinic)`, which succeeds.
3. **Backtracking:** When the user requests more solutions (`;`), Prolog backtracks to try the next `needsConsultation(X)` fact (`james`, `nick`, `brian`, `grace`), succeeding for `james` and `nick` and failing for `brian` and `grace` because their clinics are not overcrowded.

---

## 4. Utility Predicates (`findall/3`)

To make reporting convenient, Section 5 of `healthcare_booking_system.pl` provides aggregation predicates (`allDelayed/1`, `allCanBook/1`, `allAvailable/1`, `allOvercrowded/1`) using Prolog's built-in `findall/3` (and `sort/2` to remove duplicates in `allCanBook/1`).

---

## 5. Correspondence to Predicate Calculus

Every rule in `healthcare_booking_system.pl` is a direct Horn-clause translation of the First-Order Predicate Calculus expressions documented in [`../02_Predicate_Calculus/PREDICATE_CALCULUS.md`](../02_Predicate_Calculus/PREDICATE_CALCULUS.md).
