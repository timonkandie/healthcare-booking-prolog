# Prolog Implementation

This folder contains the three stages of our Prolog knowledge base development, progressing from the initial resident-access model to the complete healthcare booking and overcrowding system.

---

## Files in This Folder

1. **[`Medical_Access.pl`](Medical_Access.pl)** *(Stage 1 — Initial Resident Access Model)*  
   Models local residents (`resident/1`) and identifies who requires medical consultation (`medicalConsultation/1`), professional advice (`professionalAdvice/1`), either (`problem/1`), or both (`bothProblems/1`).

2. **[`healthcare.pl`](healthcare.pl)** *(Stage 2 — Core Booking & Overcrowding Prototype)*  
   Introduces patients, doctors, clinics, availability, clinic registration, and overcrowding with the three core rules: `books/2`, `accept/1`, and `delayed/1`.

3. **[`healthcare_booking_system.pl`](healthcare_booking_system.pl)** *(Stage 3 — Final Integrated Knowledge Base)*  
   The primary, expanded implementation with multiple clinics, doctors, and patients, plus additional reasoning rules (`unaffected/1`, `clinicHasWaiting/1`, `canBeHelped/1`, `unavailable/1`) and `findall/3` utility predicates (`allDelayed/1`, `allCanBook/1`, `allAvailable/1`, `allOvercrowded/1`).

---

## How `healthcare_booking_system.pl` Works

- **Facts** define unconditional truths about entities (`patient/1`, `doctor/1`, `clinic/1`) and their current states (`needsConsultation/1`, `available/1`, `registered/2`, `overcrowded/1`).
- **Rules** use `:-` (logical implication) and `,` (conjunction) to infer new knowledge:
  - `books(X, Y)` succeeds when `X` is a patient needing consultation and `Y` is an available doctor.
  - `delayed(X)` succeeds when `X` needs consultation and is registered at an `overcrowded` clinic `Y`.
  - `unaffected(X)` and `unavailable(X)` use negation as failure (`\+`) under Prolog's closed-world assumption.
- **Evaluation:** Prolog resolves queries top-to-bottom via unification and backtracking.

---

## Running the Knowledge Bases

Install [SWI-Prolog](https://www.swi-prolog.org/Download.html) and run any of the files:

```bash
swipl 03_Prolog_Implementation/healthcare_booking_system.pl
```

Or consult inside the SWI-Prolog console:

```prolog
?- consult('healthcare_booking_system.pl').
```
