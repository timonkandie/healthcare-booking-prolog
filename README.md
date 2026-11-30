# Healthcare Booking and Consultation System Using Prolog

**Course:** Knowledge Representation and Reasoning  
**Implementation Language:** Prolog (SWI-Prolog)  
**Knowledge Representation:** First-Order Predicate Calculus (FOPC)

---

## 1. Group Members

This was a collaborative group project in which **all tasks were contributed upon evenly** by all four members (see [`07_Group_Information/group_members.md`](07_Group_Information/group_members.md)):

- **Timon Kandie**   *      C026-01-0956/2025*
- **Pheneas Lazarus**
- **Onesmus**
- **Marion Tenai**

---

## 2. Project Introduction

This project models and reasons about challenges in accessing timely medical consultations using **First-Order Predicate Calculus (FOPC)** and **Prolog**. It demonstrates how a real-world community healthcare problem can be formalized into logical predicates and rules, then queried automatically using SWI-Prolog.

> **AI Verification Note:**  
> The group drafted the problem formulation and predicate calculus statements collaboratively first. AI tools were then used to **confirm and verify** the predicate logic statements we had already discussed, correcting us where we were cumulatively wrong.

---

## 3. Background & Problem Statement

From the group's holiday research assignment, we selected the following community healthcare access problem:

- **Delayed Access:** Many residents struggle to access timely medical consultations or professional advice.
- **Overcrowded Clinics:** Local clinics are often overcrowded, requiring patients to wait for hours even for basic consultations.
- **Inefficient Booking:** Small local healthcare providers (private clinics and pharmacies) lack efficient systems for managing bookings, leading to lost revenue and frustrated customers.

---

## 4. Project Objectives

1. Identify and describe the healthcare access problem from the group's holiday research.
2. Translate the problem into First-Order Predicate Calculus.
3. Define the relevant entities, predicates, facts, and logical relationships.
4. Implement the knowledge representation in Prolog.
5. Develop rules to reason about patient bookings, doctor availability, and consultation delays.
6. Test the implementation using SWI-Prolog queries and document the results.
7. Present the completed project in a five-minute explanatory video.

---

## 5. Two Related Aspects of the Problem

1. **Patient Access and Consultation Booking:** Models patients needing consultations (`needsConsultation/1`), available doctors (`available/1`), and the conditions under which a patient can book a doctor (`books/2`, `accept/1`).
2. **Clinic Overcrowding and Consultation Delays:** Models patient clinic registration (`registered/2`), clinic overcrowding (`overcrowded/1`), and the resulting consultation delays (`delayed/1`, `unaffected/1`).

---

## 6. Predicate Calculus Overview

The formal logical representation defines the universe of discourse, base and derived predicates, and quantified FOPC rules:

- [`02_Predicate_Calculus/medical_access_logic.md`](02_Predicate_Calculus/medical_access_logic.md) — Formal logic for the initial `Medical_Access.pl` model.
- [`02_Predicate_Calculus/PREDICATE_CALCULUS.md`](02_Predicate_Calculus/PREDICATE_CALCULUS.md) — Full FOPC representation for `healthcare_booking_system.pl`, including:
  - $\forall X \forall Y \, (\text{books}(X, Y) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \text{doctor}(Y) \land \text{available}(Y))$
  - $\forall X \, (\text{delayed}(X) \leftrightarrow \text{needsConsultation}(X) \land \exists Y \, (\text{registered}(X, Y) \land \text{overcrowded}(Y)))$

---

## 7. Prolog Implementation Overview

All Prolog knowledge bases and technical explanations are in [`03_Prolog_Implementation/README.md`](03_Prolog_Implementation/README.md):

- [`03_Prolog_Implementation/Medical_Access.pl`](03_Prolog_Implementation/Medical_Access.pl) — Initial resident medical consultation & professional advice model.
- [`03_Prolog_Implementation/healthcare.pl`](03_Prolog_Implementation/healthcare.pl) — Core booking and overcrowding prototype.
- [`03_Prolog_Implementation/healthcare_booking_system.pl`](03_Prolog_Implementation/healthcare_booking_system.pl) — Primary integrated knowledge base.

---

## 8. Sample Queries and Results

All three Prolog files were tested in SWI-Prolog 10.0.2, with full outputs documented in `04_Testing_and_Results/`:

- [`04_Testing_and_Results/medical_access_tests.md`](04_Testing_and_Results/medical_access_tests.md)
- [`04_Testing_and_Results/healthcare_tests.md`](04_Testing_and_Results/healthcare_tests.md)
- [`04_Testing_and_Results/booking_system_tests.md`](04_Testing_and_Results/booking_system_tests.md)

```prolog
?- books(mary, D).
D = dr_olive ;
D = dr_peter ;
D = dr_kim.

?- books(alice, D).
false.

?- delayed(P).
P = mary ;
P = james ;
P = nick.

?- unaffected(P).
P = brian ;
P = grace.
```

---

## 9. How to Run the Program

1. Install [SWI-Prolog](https://www.swi-prolog.org/Download.html).
2. Run the primary knowledge base:
   ```bash
   swipl 03_Prolog_Implementation/healthcare_booking_system.pl
   ```
3. Run any query at the `?-` prompt (e.g., `?- delayed(P).` or `?- allCanBook(L).`).

---

## 10. Explanatory Video

- **Presentation Video:** [`06_Video_Presentation/group_presentation.mp4`](06_Video_Presentation/group_presentation.mp4)
- **Video Script:** [`06_Video_Presentation/VIDEO_SCRIPT.md`](06_Video_Presentation/VIDEO_SCRIPT.md)

---

## 11. Repository Structure

```text
healthcare-booking-prolog/
│
├── README.md
│
├── 01_Research/
│   └── problem_description.md
│
├── 02_Predicate_Calculus/
│   ├── PREDICATE_CALCULUS.md
│   └── medical_access_logic.md
│
├── 03_Prolog_Implementation/
│   ├── README.md
│   ├── Medical_Access.pl
│   ├── healthcare.pl
│   └── healthcare_booking_system.pl
│
├── 04_Testing_and_Results/
│   ├── medical_access_tests.md
│   ├── healthcare_tests.md
│   └── booking_system_tests.md
│
├── 05_Supplementary_Materials/
│   ├── README.md
│   └── screenshots/
│       ├── medical_access_code.png
│       ├── medical_access_query_results.png
│       ├── early_prolog_prototype_and_console.jpeg
│       └── handwritten_predicate_calculus_notes.jpeg
│
├── 06_Video_Presentation/
│   ├── group_presentation.mp4
│   └── VIDEO_SCRIPT.md
│
└── 07_Group_Information/
    └── group_members.md
```
