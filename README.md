# Healthcare Booking & Consultation System — Prolog Knowledge Base

> **Course:** Knowledge Representation & Reasoning  
> **Problem Domain:** Healthcare Access & Appointment Booking  
> **Language:** Prolog (SWI-Prolog compatible)

---

## Problem Statement

Many residents struggle to access timely medical consultations or professional advice due to:

1. **Overcrowded clinics** — patients wait hours for basic consultations.
2. **No efficient booking system** — local healthcare businesses (pharmacies, private clinics) lose revenue and frustrate customers.
3. **Poor resource matching** — patients are not matched to the right specialist or nearest available doctor.

This project models the problem domain using **First-Order Predicate Calculus** and implements the knowledge representation in **Prolog**, enabling automated reasoning about doctor availability, patient-doctor matching, clinic capacity, and intelligent booking recommendations.

---

## Project Structure

```
├── healthcare_booking_system.pl   # Main Prolog knowledge base
├── PREDICATE_CALCULUS.md          # Formal predicate calculus description
├── VIDEO_SCRIPT.md                # 5-minute explanatory video script
├── README.md                      # This file
└── screenshots/                   # Query result screenshots (if any)
```

---

## Knowledge Representation Overview

### Entities (Facts)

| Entity | Predicate | Example |
|--------|-----------|---------|
| Patients | `patient(Name, Age, Location)` | `patient(mary, 32, nairobi)` |
| Doctors | `doctor(Name, Specialization, Clinic)` | `doctor(dr_olive, general_practice, city_clinic)` |
| Clinics | `clinic(Name, Location, Capacity)` | `clinic(city_clinic, nairobi, 50)` |
| Pharmacies | `pharmacy(Name, Location)` | `pharmacy(wellness_pharmacy, nairobi)` |

### Relationships (Rules)

| Rule | Purpose |
|------|---------|
| `overcrowded(Clinic)` | Clinic's patient count ≥ capacity |
| `experiences_delay(Patient)` | Patient's local clinic is overcrowded |
| `suitable_doctor(Patient, Doctor)` | Doctor's specialization treats the patient's condition |
| `can_book(Patient, Doctor, Day, Slot)` | Patient can book an open slot with a suitable doctor |
| `recommend_doctor(Patient, Doctor, Day, Slot)` | Recommends a local, available, suitable doctor |
| `needs_referral(Patient)` | Patient needs specialist care beyond general practice |
| `alternative_clinic(Patient, Clinic)` | Finds non-overcrowded clinics |
| `nearby_pharmacy(Patient, Pharmacy)` | Finds pharmacies in the patient's location |
| `is_emergency(Patient)` | Identifies emergency cases for prioritization |
| `underserved(Location)` | All clinics in a location are overcrowded |

---

## How to Run

### Prerequisites

- [SWI-Prolog](https://www.swi-prolog.org/Download.html) installed on your system.

### Running the Knowledge Base

```bash
# Open SWI-Prolog with the knowledge base
swipl healthcare_booking_system.pl
```

### Sample Queries

```prolog
% 1. Check if a clinic is overcrowded
?- overcrowded(city_clinic).
% Expected: true

% 2. Find patients experiencing delays
?- experiences_delay(X).
% Expected: X = mary ; X = nick ; X = brian ; X = ruth

% 3. Find the right doctor for a patient
?- suitable_doctor(james, Doctor).
% Expected: Doctor = dr_peter

% 4. Find available booking slots
?- can_book(nick, Doctor, Day, TimeSlot).
% Expected: Doctor = dr_olive, Day = wednesday, TimeSlot = morning ; ...

% 5. Get doctor recommendations for a patient
?- recommend_doctor(brian, Doctor, Day, TimeSlot).

% 6. Check if a patient needs a specialist referral
?- needs_referral(james).
% Expected: true

% 7. Find alternative (non-overcrowded) clinics
?- alternative_clinic(mary, Clinic).

% 8. Find nearby pharmacies
?- nearby_pharmacy(mary, Pharmacy).
% Expected: Pharmacy = wellness_pharmacy

% 9. Check for emergency patients
?- is_emergency(brian).
% Expected: true

% 10. Identify underserved locations
?- underserved(Location).

% 11. Get all delayed patients as a list
?- all_delayed_patients(Patients).

% 12. Find all overcrowded clinics
?- all_overcrowded_clinics(Clinics).
```

---

## Predicate Calculus Formalization

The full formal description using First-Order Predicate Calculus is documented in [`PREDICATE_CALCULUS.md`](PREDICATE_CALCULUS.md). It includes:

- Universe of Discourse
- Predicate definitions with arities
- Formal rules using quantifiers (∀, ∃), logical connectives (∧, ∨, ¬, ↔), and their mapping to Prolog.

---

## Video Explanation

A 5-minute explanatory video script is available in [`VIDEO_SCRIPT.md`](VIDEO_SCRIPT.md). The video covers:

1. The problem statement
2. Predicate calculus formalization
3. Prolog implementation walkthrough
4. Live query demonstrations
5. Conclusions and practical applications

---

## Key Concepts Demonstrated

- **Knowledge Representation** using facts and rules
- **First-Order Predicate Calculus** to formalize real-world problems
- **Prolog inference engine** for automated reasoning
- **Negation as failure** (`\+`) for closed-world assumption
- **Unification and backtracking** for flexible queries
- **`findall/3`** for aggregation queries

---

## License

This project is created for academic purposes as part of the Knowledge Representation & Reasoning course.
