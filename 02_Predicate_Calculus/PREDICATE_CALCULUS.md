# First-Order Predicate Calculus (FOPC) Representation

## Healthcare Booking and Consultation System

This document formalizes the selected healthcare access problem using **First-Order Predicate Calculus (FOPC)**, establishing the mathematical foundation for the Prolog knowledge base in [`../03_Prolog_Implementation/healthcare_booking_system.pl`](../03_Prolog_Implementation/healthcare_booking_system.pl).

> **Note on AI Assistance:**  
> The group initially drafted the predicate calculus statements collaboratively on paper (see [`../05_Supplementary_Materials/screenshots/`](../05_Supplementary_Materials/screenshots/)). AI tools were subsequently used to **verify and confirm** the predicate logic statements we had already discussed, correcting us where our cumulative reasoning contained errors (for example, ensuring variables in quantified rules were properly linked across predicates such as patient registration and clinic overcrowding).

---

## A. Universe of Discourse

The domain of discourse $U$ consists of all healthcare entities represented in the system:

- **Patients:** $\{ \text{mary}, \text{james}, \text{nick}, \text{alice}, \text{brian}, \text{grace} \}$
- **Doctors:** $\{ \text{dr\_olive}, \text{dr\_peter}, \text{dr\_joy}, \text{dr\_kim} \}$
- **Clinics:** $\{ \text{city\_clinic}, \text{community\_health}, \text{wellness\_center} \}$

---

## B. Predicate Definitions

Every predicate below matches the exact predicate names and arities used in `healthcare_booking_system.pl`.

### 1. Base Predicates (Facts)

| Predicate | Arity | Meaning |
|---|---|---|
| `patient(X)` | 1 | `X` is a patient |
| `doctor(X)` | 1 | `X` is a doctor |
| `clinic(X)` | 1 | `X` is a clinic |
| `needsConsultation(X)` | 1 | Patient `X` currently requires a medical consultation |
| `available(X)` | 1 | Doctor `X` is currently available to see patients |
| `registered(X, Y)` | 2 | Patient `X` is registered at clinic `Y` |
| `overcrowded(X)` | 1 | Clinic `X` is currently overcrowded |

### 2. Derived Predicates (Rules)

| Predicate | Arity | Meaning |
|---|---|---|
| `books(X, Y)` | 2 | Patient `X` can book doctor `Y` |
| `accept(X)` | 1 | Doctor `X` can accept new patients |
| `delayed(X)` | 1 | Patient `X` experiences a consultation delay |
| `unaffected(X)` | 1 | Patient `X` needs consultation and is not delayed |
| `clinicHasWaiting(C)` | 1 | Clinic `C` has at least one registered patient needing consultation |
| `canBeHelped(X)` | 1 | Patient `X` can book at least one available doctor |
| `unavailable(X)` | 1 | Doctor `X` is not currently available |

---

## C. Logical Expressions

### 1. Booking Relationship (`books(X, Y)`)

A patient $X$ can book a doctor $Y$ if and only if $X$ is a patient, $X$ needs a consultation, $Y$ is a doctor, and $Y$ is available:

$$\forall X \forall Y \, \big(\text{books}(X, Y) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \text{doctor}(Y) \land \text{available}(Y)\big)$$

### 2. Doctor Acceptance (`accept(X)`)

A doctor $X$ can accept patients if and only if $X$ is a doctor and $X$ is available:

$$\forall X \, \big(\text{accept}(X) \leftrightarrow \text{doctor}(X) \land \text{available}(X)\big)$$

### 3. Overcrowding and Consultation Delay (`delayed(X)`)

A patient $X$ experiences a consultation delay if and only if $X$ needs a consultation and there exists a clinic $Y$ such that $X$ is registered at $Y$ and $Y$ is overcrowded:

$$\forall X \, \big(\text{delayed}(X) \leftrightarrow \text{needsConsultation}(X) \land \exists Y \, (\text{registered}(X, Y) \land \text{overcrowded}(Y))\big)$$

### 4. Unaffected Patients (`unaffected(X)`)

A patient $X$ needs a consultation and is unaffected by delays if and only if $X$ is a patient, $X$ needs a consultation, and $X$ is not delayed:

$$\forall X \, \big(\text{unaffected}(X) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \neg \text{delayed}(X)\big)$$

### 5. Clinic Has Waiting Patients (`clinicHasWaiting(C)`)

A clinic $C$ has waiting patients if and only if $C$ is a clinic and there exists a patient $X$ registered at $C$ who needs a consultation:

$$\forall C \, \big(\text{clinicHasWaiting}(C) \leftrightarrow \text{clinic}(C) \land \exists X \, (\text{registered}(X, C) \land \text{needsConsultation}(X))\big)$$

### 6. Patient Can Be Helped (`canBeHelped(X)`)

A patient $X$ can be helped if and only if $X$ is a patient, $X$ needs a consultation, and there exists at least one available doctor $Y$:

$$\forall X \, \big(\text{canBeHelped}(X) \leftrightarrow \text{patient}(X) \land \text{needsConsultation}(X) \land \exists Y \, (\text{doctor}(Y) \land \text{available}(Y))\big)$$

### 7. Unavailable Doctor (`unavailable(X)`)

A doctor $X$ is unavailable if and only if $X$ is a doctor and $X$ is not available:

$$\forall X \, \big(\text{unavailable}(X) \leftrightarrow \text{doctor}(X) \land \neg \text{available}(X)\big)$$

---

## D. Explanation of Logical Operators

| Symbol | Name | Meaning in This Domain |
|---|---|---|
| $\forall$ | Universal Quantifier | "For all" — states that a rule holds for every entity in the domain (e.g., all patients or all doctors). |
| $\exists$ | Existential Quantifier | "There exists" — states that at least one matching entity exists (e.g., at least one overcrowded clinic `Y` where patient `X` is registered). |
| $\land$ | Conjunction (AND) | All connected conditions must be true simultaneously (e.g., `patient(X)` AND `needsConsultation(X)`). |
| $\lor$ | Disjunction (OR) | At least one of the connected conditions must be true (used in early problem formulation for medical consultation OR professional advice). |
| $\neg$ | Negation (NOT) | Reverses the truth value; in Prolog this is implemented using negation as failure (`\+`). |
| $\rightarrow$ / $\leftrightarrow$ | Implication / Equivalence | Expresses "if... then" and "if and only if" definitions linking derived predicates to their defining conditions. |

---

## E. Mapping from Predicate Calculus to Prolog

| FOPC Construct | Prolog Equivalent | Example in `healthcare_booking_system.pl` |
|---|---|---|
| $\forall X \, (H(X) \leftrightarrow B_1(X) \land B_2(X))$ | `h(X) :- b1(X), b2(X).` | `accept(X) :- doctor(X), available(X).` |
| $\land$ (Conjunction) | `,` (comma) | `patient(X), needsConsultation(X)` |
| $\neg P(X)$ (Negation) | `\+ p(X)` (negation as failure) | `\+ delayed(X)` |
| $\exists Y \, P(X, Y)$ (Existential in body) | Variable `Y` appearing only in the rule body | `registered(X, Y), overcrowded(Y)` |
| Ground Atomic Fact $P(a)$ | Unit clause `p(a).` | `overcrowded(city_clinic).` |

Through this direct mapping, every logical rule in FOPC corresponds one-to-one with a Horn clause in `healthcare_booking_system.pl`.
