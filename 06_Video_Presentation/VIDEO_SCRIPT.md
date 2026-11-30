# Five-Minute Explanatory Video Script

## Healthcare Booking and Consultation System Using Prolog

> **Target Duration:** ~5 minutes  
> **Deliverable:** `group_presentation.mp4` (in this folder)

---

## 1. Introduction (0:00 – 0:40)

- Introduce the group members and the course (**Knowledge Representation and Reasoning**).
- State the project title: **Healthcare Booking and Consultation System Using Prolog**.
- Briefly mention the project workflow: holiday research selection → First-Order Predicate Calculus formalization → AI verification of group-drafted logic → Prolog implementation → testing.

---

## 2. The Selected Research Problem (0:40 – 1:35)

- Present the problem from the group's holiday research:
  1. Residents struggle to access timely medical consultations and professional advice.
  2. Local clinics are often overcrowded, requiring patients to wait for hours even for basic consultations.
  3. Small local healthcare businesses (clinics and pharmacies) lack efficient booking systems.
- Explain the two connected aspects modeled in this project:
  - **Aspect 1:** Patient access, doctor availability, and consultation booking (`books/2`, `accept/1`).
  - **Aspect 2:** Clinic registration, clinic overcrowding, and consultation delays (`registered/2`, `overcrowded/1`, `delayed/1`).

---

## 3. First-Order Predicate Calculus Representation (1:35 – 2:40)

- Show the Universe of Discourse (patients, doctors, clinics) and base predicates (`patient/1`, `doctor/1`, `clinic/1`, `needsConsultation/1`, `available/1`, `registered/2`, `overcrowded/1`).
- Walk through the key formal expressions:
  - **Booking:** $\forall X \forall Y \, (\text{books}(X, Y) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \text{doctor}(Y) \land \text{available}(Y))$
  - **Delay:** $\forall X \, (\text{delayed}(X) \leftrightarrow \text{needsConsultation}(X) \land \exists Y \, (\text{registered}(X, Y) \land \text{overcrowded}(Y)))$
- Highlight that the group drafted the initial predicate logic on paper and used AI to **confirm and verify** our statements, correcting us where we were cumulatively wrong.

---

## 4. Prolog Implementation Walkthrough (2:40 – 3:40)

- Open `03_Prolog_Implementation/healthcare_booking_system.pl`.
- Show how facts represent patients, doctors, clinics, consultation needs, availability, registration, and overcrowding.
- Show how rules (`books/2`, `accept/1`, `delayed/1`, `unaffected/1`, `unavailable/1`) map directly from the FOPC formulas.

---

## 5. Live SWI-Prolog Query Demonstration (3:40 – 4:35)

- Consult `healthcare_booking_system.pl` in SWI-Prolog.
- Run and explain key queries:
  - `?- needsConsultation(P).`
  - `?- available(D).`
  - `?- books(mary, D).` and `?- books(alice, D).` (showing why `alice` returns `false`)
  - `?- overcrowded(city_clinic).`
  - `?- delayed(P).` and `?- unaffected(P).`
  - `?- allDelayed(Patients).`

---

## 6. Conclusion and Model Limitations (4:35 – 5:00)

- Summarize how Predicate Calculus and Prolog work together to reason over healthcare booking and overcrowding.
- State the model's academic scope and limitations clearly (it models logical relationships for reasoning; it does not perform live appointment scheduling, calculate exact wait times, or make clinical decisions).
- Thank the lecturer and conclude.
