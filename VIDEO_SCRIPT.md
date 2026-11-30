# Video Script — Healthcare Booking System in Prolog

> **Duration:** ~5 minutes  
> **Format:** Screen recording with narration

---

## SLIDE 1: Title (0:00 – 0:20)

**[Show title slide]**

> *"Hello! Welcome to this presentation on our Knowledge Representation and Reasoning project. Today we'll be looking at how we can use Predicate Calculus and Prolog to model a real-world healthcare problem — specifically, the difficulty residents face in accessing timely medical consultations and the lack of efficient booking systems in local clinics."*

---

## SLIDE 2: The Problem (0:20 – 1:00)

**[Show bullet points of the problem]**

> *"Let's start with the problem. In many communities:*
>
> *First — residents struggle to get timely medical consultations. Clinics are overcrowded, and patients often wait for hours just for a basic consultation.*
>
> *Second — small healthcare businesses like pharmacies and private clinics don't have efficient systems for managing bookings. This leads to lost revenue and frustrated customers.*
>
> *Third — there's no intelligent system to match patients to the right specialist or find the nearest available doctor.*
>
> *Our goal is to represent this problem formally and build a system that can reason about doctor availability, patient matching, and clinic capacity."*

---

## SLIDE 3: Predicate Calculus Formalization (1:00 – 2:00)

**[Show the predicate definitions table]**

> *"To formalize this problem, we use First-Order Predicate Calculus. We define predicates for each entity in our domain:*
>
> - *`patient(Name, Age, Location)` represents a patient*
> - *`doctor(Name, Specialization, Clinic)` represents a doctor*
> - *`clinic(Name, Location, Capacity)` represents a clinic with its capacity*
> - *`needs_consultation(Patient, Type)` represents what kind of consultation a patient needs*
> - *`has_condition(Patient, Condition)` captures the patient's medical condition*
>
> *We then define rules using logical connectives. For example, the rule for an overcrowded clinic is:*
>
> *For all clinics c: overcrowded(c) if and only if there exist values l, cap, and n such that clinic(c, l, cap) AND current_patient_count(c, n) AND n is greater than or equal to cap.*
>
> *This means a clinic is overcrowded when the number of patients meets or exceeds its capacity."*

**[Show the formal notation on screen]**

---

## SLIDE 4: Prolog Implementation — Facts (2:00 – 2:45)

**[Show the Prolog file — facts section]**

> *"Now let's look at the Prolog implementation. Prolog is a logic programming language that maps directly from predicate calculus.*
>
> *Our knowledge base starts with facts. Here we define 8 patients with their ages and locations, 6 doctors with their specializations, 5 clinics with their locations and capacities, and 3 pharmacies.*
>
> *For example, `patient(mary, 32, nairobi)` states that Mary is a 32-year-old patient in Nairobi. `doctor(dr_olive, general_practice, city_clinic)` states that Dr. Olive is a general practitioner at City Clinic.*
>
> *We also define which patients need consultations, their conditions, doctor availability by day and time slot, and the condition-to-specialization mappings."*

---

## SLIDE 5: Prolog Implementation — Rules (2:45 – 3:45)

**[Show the Prolog file — rules section]**

> *"The power of Prolog lies in its rules. Let me walk through the key ones:*
>
> *The `overcrowded` rule checks if a clinic's patient count exceeds its capacity.*
>
> *The `suitable_doctor` rule matches a patient to a doctor — it checks if the patient has a condition, finds which specialization treats that condition, and then finds a doctor with that specialization.*
>
> *The `can_book` rule is our booking logic — a patient can book if they need consultation, there's a suitable and available doctor, and that time slot isn't already taken. The negation `\\+` means 'not' — Prolog uses negation as failure, which aligns with the closed-world assumption.*
>
> *The `recommend_doctor` rule goes further — it prioritizes doctors in the same location as the patient, so patients can find nearby care first.*
>
> *We also have rules for identifying emergency cases, finding alternative clinics when the patient's local one is overcrowded, and detecting underserved locations where all clinics are at capacity."*

---

## SLIDE 6: Live Demo — Queries (3:45 – 4:30)

**[Switch to SWI-Prolog terminal]**

> *"Let me demonstrate some queries. I'll load our knowledge base in SWI-Prolog.*
>
> *First, let's check: is City Clinic overcrowded? We type `overcrowded(city_clinic)` and we get `true` — because it has 48 patients out of 50 capacity.*
>
> *Next, who experiences delay? `experiences_delay(X)` gives us Mary, Nick, Brian, and Ruth — all patients in Nairobi where the clinic is overcrowded.*
>
> *Who is the suitable doctor for James who has heart disease? `suitable_doctor(james, Doctor)` returns `dr_peter` — our cardiologist.*
>
> *Can Nick book an appointment? `can_book(nick, Doctor, Day, TimeSlot)` shows available options — Dr. Olive on Wednesday morning, Dr. Kim on various days.*
>
> *Does James need a specialist referral? `needs_referral(james)` returns `true` because heart disease isn't handled by general practice.*
>
> *And finally, `nearby_pharmacy(mary, Pharmacy)` gives us `wellness_pharmacy` in Nairobi."*

---

## SLIDE 7: Conclusion (4:30 – 5:00)

**[Show summary slide]**

> *"To summarize: we've successfully represented a real-world healthcare access problem using First-Order Predicate Calculus and implemented it in Prolog.*
>
> *Our system can:*
> - *Identify overcrowded clinics and delayed patients*
> - *Match patients to suitable doctors based on their conditions*
> - *Check appointment availability and prevent double-booking*
> - *Recommend nearby doctors and alternative clinics*
> - *Prioritize emergency cases*
> - *Identify underserved locations for healthcare planning*
>
> *This demonstrates how Knowledge Representation and logical reasoning can solve practical problems in healthcare management. Thank you for watching!"*

---

**[End slide with project repository link]**
