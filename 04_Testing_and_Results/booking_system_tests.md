# Test Queries and Observed Results

All queries below were executed directly in **SWI-Prolog (version 10.0.2, x64-win64)** against [`../03_Prolog_Implementation/healthcare_booking_system.pl`](../03_Prolog_Implementation/healthcare_booking_system.pl).

---

## Loading the Knowledge Base

```prolog
?- consult('healthcare_booking_system.pl').
true.
```

---

## 1. Identifying Patients and Consultation Requirements

### Query 1.1: Check if `mary` is a registered patient
```prolog
?- patient(mary).
true.
```
**Explanation:** Confirms that `mary` is defined as a patient fact in the knowledge base.

### Query 1.2: List all patients in the system
```prolog
?- patient(X).
X = mary ;
X = james ;
X = nick ;
X = alice ;
X = brian ;
X = grace.
```
**Explanation:** Prolog backtracks through all `patient/1` facts and returns all six patients.

### Query 1.3: Identify patients who require a medical consultation
```prolog
?- needsConsultation(P).
P = mary ;
P = james ;
P = nick ;
P = brian ;
P = grace.
```
**Explanation:** Five patients currently require a consultation (`alice` is a patient but does not currently require a consultation).

---

## 2. Identifying Available and Unavailable Doctors

### Query 2.1: List all doctors
```prolog
?- doctor(D).
D = dr_olive ;
D = dr_peter ;
D = dr_joy ;
D = dr_kim.
```
**Explanation:** Lists all four doctors defined in the knowledge base.

### Query 2.2: Identify available doctors
```prolog
?- available(D).
D = dr_olive ;
D = dr_peter ;
D = dr_kim.
```
**Explanation:** Three doctors are currently marked as `available/1`.

### Query 2.3: Check which doctors can accept patients (`accept/1`)
```prolog
?- accept(D).
D = dr_olive ;
D = dr_peter ;
D = dr_kim.
```
**Explanation:** Satisfies `accept(X) :- doctor(X), available(X).`, confirming these three doctors can accept patients.

### Query 2.4: Identify unavailable doctors (`unavailable/1`)
```prolog
?- unavailable(D).
D = dr_joy.
```
**Explanation:** Uses negation as failure (`\+ available(X)`) to identify that `dr_joy` is not currently available.

---

## 3. Checking Patient-Doctor Booking Conditions (`books/2`)

### Query 3.1: Which doctors can `mary` book?
```prolog
?- books(mary, D).
D = dr_olive ;
D = dr_peter ;
D = dr_kim.
```
**Explanation:** `mary` is a patient who needs a consultation, so she satisfies `books(mary, D)` for every doctor `D` who is currently available.

### Query 3.2: Can `alice` book a doctor?
```prolog
?- books(alice, D).
false.
```
**Explanation:** Although `alice` is a `patient(alice)` fact, she does not have a `needsConsultation(alice)` fact, so the `books/2` rule fails as expected.

---

## 4. Identifying Overcrowded Clinics

### Query 4.1: Is `city_clinic` overcrowded?
```prolog
?- overcrowded(city_clinic).
true.
```
**Explanation:** Confirms `city_clinic` is marked as overcrowded.

### Query 4.2: Is `community_health` overcrowded?
```prolog
?- overcrowded(community_health).
false.
```
**Explanation:** Under the closed-world assumption, `community_health` is not overcrowded because no `overcrowded(community_health)` fact exists.

### Query 4.3: Where is `mary` registered?
```prolog
?- registered(mary, Where).
Where = city_clinic.
```
**Explanation:** Shows `mary` is registered at `city_clinic`.

---

## 5. Identifying Patients Experiencing Consultation Delays (`delayed/1` and `unaffected/1`)

### Query 5.1: Which patients experience consultation delays?
```prolog
?- delayed(P).
P = mary ;
P = james ;
P = nick.
```
**Explanation:** `mary`, `james`, and `nick` all need a consultation and are registered at `city_clinic`, which is overcrowded.

### Query 5.2: Is `brian` delayed?
```prolog
?- delayed(brian).
false.
```
**Explanation:** Although `brian` needs a consultation, he is registered at `community_health`, which is not overcrowded.

### Query 5.3: Which patients need a consultation and are unaffected by delays?
```prolog
?- unaffected(P).
P = brian ;
P = grace.
```
**Explanation:** `brian` (at `community_health`) and `grace` (at `wellness_center`) need consultations and are registered at non-overcrowded clinics.

---

## 6. Utility & Aggregation Queries (`findall/3`)

### Query 6.1: Collect all delayed patients in a list
```prolog
?- allDelayed(Patients).
Patients = [mary, james, nick].
```

### Query 6.2: Collect all patients who can book a doctor (sorted)
```prolog
?- allCanBook(Patients).
Patients = [brian, grace, james, mary, nick].
```

### Query 6.3: Collect all available doctors in a list
```prolog
?- allAvailable(Doctors).
Doctors = [dr_olive, dr_peter, dr_kim].
```

### Query 6.4: Collect all overcrowded clinics in a list
```prolog
?- allOvercrowded(Clinics).
Clinics = [city_clinic].
```

### Query 6.5: Check which clinics have registered patients needing consultation
```prolog
?- clinicHasWaiting(C).
C = city_clinic ;
C = city_clinic ;
C = city_clinic ;
C = community_health ;
C = wellness_center.
```
**Explanation:** Returns each clinic for every registered patient who currently needs a consultation (`city_clinic` appears three times for `mary`, `james`, and `nick`; `community_health` once for `brian`; `wellness_center` once for `grace`).
