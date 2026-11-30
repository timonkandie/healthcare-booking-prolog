# Predicate Calculus — Healthcare Booking & Consultation System

## 1. Problem Statement

Many residents struggle to access timely medical consultations. Local clinics are overcrowded, requiring patients to wait for hours. Small healthcare businesses (pharmacies, private clinics) lack efficient booking systems, leading to lost revenue and frustrated customers.

This document formalises the problem domain using **First-Order Predicate Calculus (FOPC)** so that it can be directly implemented as a Prolog knowledge base.

---

## 2. Universe of Discourse

| Symbol | Domain |
|--------|--------|
| `P`    | Set of all patients |
| `D`    | Set of all doctors |
| `C`    | Set of all clinics |
| `Ph`   | Set of all pharmacies |
| `S`    | Set of all medical specializations |
| `Cond` | Set of all medical conditions |
| `L`    | Set of all locations |
| `Day`  | Set of weekdays |
| `T`    | Set of time-slots {morning, afternoon, evening} |
| `Type` | Set of consultation types {general, specialist, emergency, followup} |

---

## 3. Predicates (Atomic Formulae)

### 3.1 Entity Predicates

| Predicate | Arity | Meaning |
|-----------|-------|---------|
| `patient(p, a, l)` | 3 | Person `p` is a patient of age `a` living in location `l` |
| `doctor(d, s, c)` | 3 | Person `d` is a doctor with specialization `s` at clinic `c` |
| `clinic(c, l, cap)` | 3 | Clinic `c` is located in `l` with capacity `cap` |
| `pharmacy(ph, l)` | 2 | Pharmacy `ph` is located in `l` |

### 3.2 Status Predicates

| Predicate | Arity | Meaning |
|-----------|-------|---------|
| `needs_consultation(p, type)` | 2 | Patient `p` needs a consultation of type `type` |
| `has_condition(p, cond)` | 2 | Patient `p` has medical condition `cond` |
| `available(d, day, t)` | 3 | Doctor `d` is available on `day` during time-slot `t` |
| `booked(p, d, day, t)` | 4 | Patient `p` has booked doctor `d` on `day` at time `t` |
| `current_patient_count(c, n)` | 2 | Clinic `c` currently has `n` registered patients |
| `treats(s, cond)` | 2 | Specialization `s` treats condition `cond` |

---

## 4. Formal Rules in Predicate Calculus

### Rule 1: Overcrowded Clinic

A clinic is overcrowded when the number of patients meets or exceeds its capacity.

```
∀c ∈ C: overcrowded(c) ↔ ∃l, cap, n:
    clinic(c, l, cap) ∧ current_patient_count(c, n) ∧ n ≥ cap
```

### Rule 2: Patient Experiences Delay

A patient experiences delay if they need a consultation and the clinic in their location is overcrowded.

```
∀p ∈ P: experiences_delay(p) ↔ ∃l, c, type:
    patient(p, _, l) ∧ clinic(c, l, _) ∧ overcrowded(c) ∧ needs_consultation(p, type)
```

### Rule 3: Suitable Doctor

A doctor is suitable for a patient if the doctor's specialization treats the patient's condition.

```
∀p ∈ P, ∀d ∈ D: suitable_doctor(p, d) ↔ ∃cond, s:
    has_condition(p, cond) ∧ treats(s, cond) ∧ doctor(d, s, _)
```

### Rule 4: Can Book

A patient can book an appointment if they need consultation, a suitable doctor is available, and the slot is not already taken.

```
∀p ∈ P, ∀d ∈ D, ∀day ∈ Day, ∀t ∈ T:
    can_book(p, d, day, t) ↔
        patient(p, _, _) ∧ needs_consultation(p, _) ∧
        suitable_doctor(p, d) ∧ available(d, day, t) ∧
        ¬∃p': booked(p', d, day, t)
```

### Rule 5: Needs Referral

A patient needs a referral to a specialist if they need specialist consultation and their condition is not treatable by general practice.

```
∀p ∈ P: needs_referral(p) ↔
    needs_consultation(p, specialist) ∧
    ∃cond: has_condition(p, cond) ∧ ¬treats(general_practice, cond)
```

### Rule 6: Same Location

A patient and doctor share the same location when the doctor's clinic is in the patient's location.

```
∀p ∈ P, ∀d ∈ D: same_location(p, d) ↔ ∃l, c:
    patient(p, _, l) ∧ doctor(d, _, c) ∧ clinic(c, l, _)
```

### Rule 7: Recommend Local Doctor

Recommend a doctor who is in the same location and available.

```
∀p ∈ P, ∀d ∈ D, ∀day ∈ Day, ∀t ∈ T:
    recommend_doctor(p, d, day, t) ↔
        same_location(p, d) ∧ can_book(p, d, day, t)
```

### Rule 8: Emergency Priority

A patient is an emergency case if their consultation type is `emergency`.

```
∀p ∈ P: is_emergency(p) ↔ needs_consultation(p, emergency)
```

### Rule 9: Alternative Clinic

A clinic is an alternative for a patient if it is not overcrowded.

```
∀p ∈ P, ∀c ∈ C: alternative_clinic(p, c) ↔
    patient(p, _, _) ∧ needs_consultation(p, _) ∧
    clinic(c, _, _) ∧ ¬overcrowded(c)
```

### Rule 10: Nearby Pharmacy

A pharmacy is nearby a patient if they share the same location.

```
∀p ∈ P, ∀ph ∈ Ph: nearby_pharmacy(p, ph) ↔ ∃l:
    patient(p, _, l) ∧ pharmacy(ph, l)
```

### Rule 11: Clinic Has Capacity

A clinic has available capacity when its patient count is below its maximum.

```
∀c ∈ C: has_capacity(c) ↔ ∃l, cap, n:
    clinic(c, l, cap) ∧ current_patient_count(c, n) ∧ n < cap
```

### Rule 12: Underserved Location

A location is underserved when all its clinics are overcrowded.

```
∀l ∈ L: underserved(l) ↔
    ∃p: patient(p, _, l) ∧
    ¬∃c: (clinic(c, l, _) ∧ has_capacity(c))
```

### Rule 13: Doctor Fully Booked

A doctor is fully booked on a given day when all their available time-slots have bookings.

```
∀d ∈ D, ∀day ∈ Day: fully_booked(d, day) ↔
    doctor(d, _, _) ∧
    ¬∃t: (available(d, day, t) ∧ ¬∃p: booked(p, d, day, t))
```

---

## 5. Key Inferences Enabled

| Query | Purpose |
|-------|---------|
| Which clinics are overcrowded? | Identify bottlenecks in the system |
| Which patients experience delays? | Find affected individuals |
| Who is the suitable doctor for a patient? | Match condition to specialization |
| Can a patient book a specific slot? | Check availability and eligibility |
| Does a patient need a specialist referral? | Determine care pathway |
| Recommend a local doctor | Prioritize nearby healthcare |
| Find alternative clinics | Re-route from overcrowded facilities |
| Is a location underserved? | Highlight systemic issues for planning |

---

## 6. Mapping to Prolog

Each predicate calculus formula maps directly to a Prolog clause:

| Predicate Calculus | Prolog Implementation |
|--------------------|----------------------|
| `∀x: P(x) ↔ body` | `p(X) :- body.` |
| `∧` (conjunction) | `,` (comma) |
| `∨` (disjunction) | `;` (semicolon) |
| `¬` (negation) | `\+` (negation as failure) |
| `∃x: P(x)` | Implicit in Prolog unification |
| `∀x` (universal) | Variable scoping in clause heads |

The complete implementation is in [`healthcare_booking_system.pl`](healthcare_booking_system.pl).
