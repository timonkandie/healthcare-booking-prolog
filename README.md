# Healthcare Booking and Consultation System Using Prolog

**Course:** Knowledge Representation and Reasoning  
**Repository:** `healthcare-booking-prolog`  
**GitHub URL:** https://github.com/timonkandie/healthcare-booking-prolog  
**Implementation Language:** Prolog (SWI-Prolog)  
**Knowledge Representation:** First-Order Predicate Calculus (FOPC)

---

## 1. Group Members

See full contribution details in [`06_Group_Information/group_members.md`](06_Group_Information/group_members.md).

- **Timon Kandie** — Repository coordination, Prolog implementation, and testing
- **Finn** — Research and problem description
- **Onesmus** — Predicate calculus formalization
- **Marion** — Predicate calculus review and documentation
- **Lazarus** — Test queries and supplementary materials
- **Tenai** — Video script and presentation preparation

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

The formal logical representation defines the universe of discourse (patients, doctors, clinics), base and derived predicates, and quantified FOPC rules such as:

- $\forall X \forall Y \, (\text{books}(X, Y) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \text{doctor}(Y) \land \text{available}(Y))$
- $\forall X \, (\text{delayed}(X) \leftrightarrow \text{needsConsultation}(X) \land \exists Y \, (\text{registered}(X, Y) \land \text{overcrowded}(Y)))$

Full mathematical details and operator explanations are in [`02_Predicate_Calculus/PREDICATE_CALCULUS.md`](02_Predicate_Calculus/PREDICATE_CALCULUS.md).

---

## 7. Prolog Implementation Overview

The primary Prolog knowledge base is [`03_Prolog_Implementation/healthcare_booking_system.pl`](03_Prolog_Implementation/healthcare_booking_system.pl).

- **Facts:** 6 patients, 4 doctors, 3 clinics, consultation requirements, doctor availability, clinic registrations, and overcrowding status.
- **Rules:** `books/2`, `accept/1`, `delayed/1`, `unaffected/1`, `clinicHasWaiting/1`, `canBeHelped/1`, `unavailable/1`, plus `findall/3` aggregation utilities.
- **Technical Explanation:** [`03_Prolog_Implementation/implementation_explanation.md`](03_Prolog_Implementation/implementation_explanation.md).

---

## 8. Sample Queries and Results

Verified in SWI-Prolog 10.0.2 (full output log in [`03_Prolog_Implementation/test_queries_and_results.md`](03_Prolog_Implementation/test_queries_and_results.md)):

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
2. Navigate to `03_Prolog_Implementation/` and consult the knowledge base:
   ```bash
   swipl 03_Prolog_Implementation/healthcare_booking_system.pl
   ```
3. Run any query at the `?-` prompt (e.g., `?- delayed(P).` or `?- allCanBook(L).`).

---

## 10. Explanatory Video

The five-minute video script is located at [`05_Video_Presentation/VIDEO_SCRIPT.md`](05_Video_Presentation/VIDEO_SCRIPT.md).  
*(The video file `05_Video_Presentation/group_presentation.mp4` is staged to be uploaded as a separate step.)*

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
│   └── PREDICATE_CALCULUS.md
│
├── 03_Prolog_Implementation/
│   ├── healthcare_booking_system.pl
│   ├── test_queries_and_results.md
│   └── implementation_explanation.md
│
├── 04_Supplementary_Materials/
│   └── screenshots/
│
├── 05_Video_Presentation/
│   └── VIDEO_SCRIPT.md
│
└── 06_Group_Information/
    └── group_members.md
```
