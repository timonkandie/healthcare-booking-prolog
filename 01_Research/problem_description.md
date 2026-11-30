# Research Problem Description

## Healthcare Booking and Consultation System

**Course:** Knowledge Representation and Reasoning  
**Project Repository:** `healthcare-booking-prolog`

---

## 1. Background of the Problem

During the group's holiday research assignment, members investigated everyday community challenges that could be modeled using formal knowledge representation techniques. Among the candidate topics, the group selected the problem of **limited access to timely medical consultations and professional healthcare services** in local communities.

In many residential areas, residents rely heavily on local clinics, private practitioners, and community pharmacies for basic medical consultations and professional health advice. However, the process of finding an available doctor, booking a consultation, and being attended to on time is often disorganized and manual.

---

## 2. Core Challenges Identified

### 2.1 Difficulties Accessing Timely Medical Consultations

Many residents struggle to obtain timely medical consultations or professional advice when they need them. Patients often arrive at healthcare facilities without knowing whether a doctor is available or whether the facility is already at capacity.

### 2.2 Doctor Availability and Consultation Booking Challenges

Small local healthcare providers — such as private clinics and pharmacies — frequently lack an efficient, structured system for managing patient bookings and tracking doctor availability. As a result:

- Patients cannot easily determine which doctors are available to accept new consultations.
- Healthcare providers experience scheduling inefficiencies, leading to frustrated customers and lost revenue.
- Matching a patient who needs a consultation to an available doctor is handled informally rather than through clear, consistent rules.

### 2.3 Overcrowded Clinics and Patient Waiting Delays

Local clinics are frequently overcrowded, requiring registered patients to wait for hours even for basic consultations. When a clinic's patient load exceeds its normal operating capacity, patients who require consultations experience significant delays, even when other clinics or doctors might not be overloaded.

---

## 3. Why the Problem Is Important

Timely access to basic medical consultation is essential for community well-being. When clinics are overcrowded and booking processes are inefficient:

- Patients with urgent or routine needs face prolonged waiting times.
- Local clinics struggle to manage patient flow effectively.
- Small healthcare businesses lose trust and revenue due to poor coordination.

Modeling this domain clearly is the first step toward understanding the logical relationships between patients, doctors, clinics, availability, and capacity.

---

## 4. Relationship to Computer Science and Knowledge Representation

This problem is well suited to **Knowledge Representation and Reasoning (KRR)** because the domain consists of:

- **Entities:** Patients, doctors, and clinics.
- **Properties (Unary Predicates):** Whether a person is a patient, whether a patient needs a consultation, whether a doctor is available, and whether a clinic is overcrowded.
- **Relationships (Binary Predicates):** Which clinic a patient is registered at, and which doctor a patient can book.
- **Inference Rules:** Logical conditions that determine when a booking is valid or when a patient is likely to experience a delay.

By translating these real-world relationships into **First-Order Predicate Calculus (FOPC)** and implementing them in **Prolog**, a computer system can automatically answer queries such as:

- Which patients currently require a consultation?
- Which doctors are available to accept patients?
- Can a specific patient book a specific doctor?
- Which clinics are overcrowded?
- Which patients are affected by consultation delays due to clinic overcrowding?

---

## 5. Scope and Limitations of the Proposed Model

To keep the knowledge base focused and faithful to the course objectives, the model has the following scope and limitations:

- **Academic Knowledge Representation:** The Prolog program models the logical structure of consultation booking and clinic overcrowding for reasoning and demonstration purposes.
- **No Real-Time Scheduling or Registration:** The system does not perform live appointment registration, store dynamic database transactions, or calculate exact waiting times in minutes or hours.
- **No Clinical Decision-Making:** The system does not diagnose medical conditions, prescribe treatments, or make clinical decisions.
- **Closed-World Assumption:** In Prolog, any fact not explicitly stated in the knowledge base is treated as false (`\+`). The model reasons strictly over the facts defined in `healthcare_booking_system.pl`.

---

## 6. Progression to Formalization

In the next stage ([`02_Predicate_Calculus/PREDICATE_CALCULUS.md`](../02_Predicate_Calculus/PREDICATE_CALCULUS.md)), this problem description is translated into formal First-Order Predicate Calculus expressions before being implemented in Prolog ([`03_Prolog_Implementation/healthcare_booking_system.pl`](../03_Prolog_Implementation/healthcare_booking_system.pl)).
