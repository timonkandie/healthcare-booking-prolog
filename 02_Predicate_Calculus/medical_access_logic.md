# Medical Access — First-Order Predicate Calculus

This document formalizes the initial resident access model implemented in [`../03_Prolog_Implementation/Medical_Access.pl`](../03_Prolog_Implementation/Medical_Access.pl).

> **AI Verification Note:**  
> The group drafted the predicate calculus statements collaboratively first, and AI tools were used to **confirm and verify** the statements we had already discussed, correcting us where our cumulative reasoning contained errors.

---

## 1. Universe of Discourse

The domain consists of local residents:
$$U = \{ \text{finn}, \text{timon}, \text{onesmus}, \text{marion}, \text{lazurus}, \text{kandie}, \text{tenai} \}$$

---

## 2. Predicates

### Base Predicates (Facts)

| Predicate | Arity | Meaning |
|---|---|---|
| `resident(X)` | 1 | `X` is a resident in the local area |
| `medicalConsultation(X)` | 1 | Resident `X` requires a medical consultation |
| `professionalAdvice(X)` | 1 | Resident `X` requires professional advice |

### Derived Predicates (Rules)

| Predicate | Arity | Meaning |
|---|---|---|
| `problem(X)` | 1 | Resident `X` struggles to access either medical consultation or professional advice |
| `bothProblems(X)` | 1 | Resident `X` struggles to access both medical consultation and professional advice |

---

## 3. Logical Expressions

### Rule 1: Access Problem (`problem(X)`)

A resident $X$ has an access problem if and only if $X$ is a resident and requires either a medical consultation **or** professional advice:

$$\forall X \, \big(\text{problem}(X) \leftrightarrow \text{resident}(X) \land (\text{medicalConsultation}(X) \lor \text{professionalAdvice}(X))\big)$$

### Rule 2: Both Problems (`bothProblems(X)`)

A resident $X$ faces both problems if and only if $X$ is a resident and requires **both** a medical consultation **and** professional advice:

$$\forall X \, \big(\text{bothProblems}(X) \leftrightarrow \text{resident}(X) \land \text{medicalConsultation}(X) \land \text{professionalAdvice}(X)\big)$$

---

## 4. Mapping to `Medical_Access.pl`

| FOPC Expression | Prolog Implementation |
|---|---|
| $\text{resident}(X) \land (\text{medicalConsultation}(X) \lor \text{professionalAdvice}(X))$ | `problem(X) :- resident(X), (medicalConsultation(X); professionalAdvice(X)).` |
| $\text{resident}(X) \land \text{medicalConsultation}(X) \land \text{professionalAdvice}(X)$ | `bothProblems(X) :- resident(X), medicalConsultation(X), professionalAdvice(X).` |
