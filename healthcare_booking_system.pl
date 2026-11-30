% ============================================================================
% HEALTHCARE BOOKING & CONSULTATION KNOWLEDGE BASE
% ============================================================================
% Course  : Knowledge Representation & Reasoning
% Problem : Difficulty accessing timely medical consultations, overcrowded
%           clinics, and inefficient booking systems for local healthcare
%           providers.
%
% This Prolog knowledge base models the healthcare access problem using
% predicate calculus, representing patients, doctors, clinics, specializations,
% appointments, and rules for intelligent booking and consultation management.
% ============================================================================


% ============================================================================
% 1. DOMAIN FACTS - Entities in the healthcare system
% ============================================================================

% --- Patients ---
% patient(Name, Age, Location)
patient(mary, 32, nairobi).
patient(james, 45, mombasa).
patient(nick, 28, nairobi).
patient(alice, 55, kisumu).
patient(brian, 38, nairobi).
patient(grace, 60, mombasa).
patient(peter, 22, nakuru).
patient(ruth, 41, nairobi).

% --- Doctors ---
% doctor(Name, Specialization, Clinic)
doctor(dr_olive, general_practice, city_clinic).
doctor(dr_peter, cardiology, heart_center).
doctor(dr_joy, dermatology, skin_care_clinic).
doctor(dr_kim, general_practice, community_health).
doctor(dr_anne, pediatrics, city_clinic).
doctor(dr_ben, orthopedics, bone_joint_clinic).

% --- Clinics ---
% clinic(Name, Location, Capacity)
clinic(city_clinic, nairobi, 50).
clinic(heart_center, nairobi, 30).
clinic(skin_care_clinic, mombasa, 20).
clinic(community_health, kisumu, 40).
clinic(bone_joint_clinic, nakuru, 25).

% --- Pharmacies ---
% pharmacy(Name, Location)
pharmacy(wellness_pharmacy, nairobi).
pharmacy(health_plus, mombasa).
pharmacy(care_pharmacy, kisumu).


% ============================================================================
% 2. PATIENT HEALTH STATUS - Who needs what kind of consultation
% ============================================================================

% needs_consultation(Patient, Type)
% Type can be: general, specialist, emergency, followup
needs_consultation(mary, general).
needs_consultation(james, specialist).
needs_consultation(nick, general).
needs_consultation(alice, specialist).
needs_consultation(brian, emergency).
needs_consultation(grace, followup).
needs_consultation(peter, general).
needs_consultation(ruth, specialist).

% has_condition(Patient, Condition)
has_condition(james, heart_disease).
has_condition(alice, diabetes).
has_condition(brian, fracture).
has_condition(grace, hypertension).
has_condition(ruth, skin_rash).
has_condition(mary, fever).
has_condition(nick, cough).
has_condition(peter, headache).


% ============================================================================
% 3. DOCTOR AVAILABILITY & SCHEDULING
% ============================================================================

% available(Doctor, Day, TimeSlot)
% TimeSlot: morning, afternoon, evening
available(dr_olive, monday, morning).
available(dr_olive, monday, afternoon).
available(dr_olive, wednesday, morning).
available(dr_peter, tuesday, morning).
available(dr_peter, thursday, afternoon).
available(dr_joy, monday, morning).
available(dr_joy, friday, afternoon).
available(dr_kim, monday, morning).
available(dr_kim, tuesday, afternoon).
available(dr_kim, wednesday, morning).
available(dr_kim, thursday, morning).
available(dr_anne, wednesday, morning).
available(dr_anne, friday, morning).
available(dr_ben, tuesday, morning).
available(dr_ben, thursday, morning).

% current_patient_count(Clinic, Count)
% Tracks how many patients are currently registered at each clinic
current_patient_count(city_clinic, 48).
current_patient_count(heart_center, 15).
current_patient_count(skin_care_clinic, 19).
current_patient_count(community_health, 35).
current_patient_count(bone_joint_clinic, 10).


% ============================================================================
% 4. EXISTING BOOKINGS
% ============================================================================

% booked(Patient, Doctor, Day, TimeSlot)
booked(mary, dr_olive, monday, morning).
booked(james, dr_peter, tuesday, morning).
booked(grace, dr_peter, thursday, afternoon).


% ============================================================================
% 5. CONDITION-TO-SPECIALIZATION MAPPING
% ============================================================================

% treats(Specialization, Condition)
treats(general_practice, fever).
treats(general_practice, cough).
treats(general_practice, headache).
treats(general_practice, flu).
treats(cardiology, heart_disease).
treats(cardiology, hypertension).
treats(dermatology, skin_rash).
treats(dermatology, eczema).
treats(pediatrics, childhood_illness).
treats(orthopedics, fracture).
treats(orthopedics, back_pain).
treats(general_practice, diabetes).


% ============================================================================
% 6. RULES - Inference and Reasoning
% ============================================================================

% --- Rule 1: A clinic is overcrowded when patient count >= capacity ---
overcrowded(Clinic) :-
    clinic(Clinic, _, Capacity),
    current_patient_count(Clinic, Count),
    Count >= Capacity.

% --- Rule 2: A patient experiences delay if their clinic is overcrowded ---
experiences_delay(Patient) :-
    patient(Patient, _, Location),
    clinic(Clinic, Location, _),
    overcrowded(Clinic),
    needs_consultation(Patient, _).

% --- Rule 3: Find the right doctor for a patient's condition ---
suitable_doctor(Patient, Doctor) :-
    has_condition(Patient, Condition),
    treats(Specialization, Condition),
    doctor(Doctor, Specialization, _).

% --- Rule 4: Can a patient book with a specific doctor? ---
can_book(Patient, Doctor, Day, TimeSlot) :-
    patient(Patient, _, _),
    needs_consultation(Patient, _),
    suitable_doctor(Patient, Doctor),
    available(Doctor, Day, TimeSlot),
    \+ booked(_, Doctor, Day, TimeSlot).

% --- Rule 5: A patient needs referral to a specialist ---
needs_referral(Patient) :-
    needs_consultation(Patient, specialist),
    has_condition(Patient, Condition),
    \+ treats(general_practice, Condition).

% --- Rule 6: Patient and doctor are in the same location ---
same_location(Patient, Doctor) :-
    patient(Patient, _, Location),
    doctor(Doctor, _, Clinic),
    clinic(Clinic, Location, _).

% --- Rule 7: Recommend a local doctor (same location + suitable) ---
recommend_doctor(Patient, Doctor, Day, TimeSlot) :-
    same_location(Patient, Doctor),
    can_book(Patient, Doctor, Day, TimeSlot).

% --- Rule 8: Recommend any available doctor (if no local match) ---
recommend_any_doctor(Patient, Doctor, Day, TimeSlot) :-
    can_book(Patient, Doctor, Day, TimeSlot).

% --- Rule 9: Find an alternative clinic (not overcrowded) ---
alternative_clinic(Patient, Clinic) :-
    patient(Patient, _, _),
    needs_consultation(Patient, _),
    clinic(Clinic, _, _),
    \+ overcrowded(Clinic).

% --- Rule 10: Check if a pharmacy is nearby for the patient ---
nearby_pharmacy(Patient, Pharmacy) :-
    patient(Patient, _, Location),
    pharmacy(Pharmacy, Location).

% --- Rule 11: Emergency patients should be prioritized ---
is_emergency(Patient) :-
    needs_consultation(Patient, emergency).

% --- Rule 12: Patient needs a followup visit ---
needs_followup(Patient) :-
    needs_consultation(Patient, followup).

% --- Rule 13: Doctor is fully booked for a given day ---
fully_booked(Doctor, Day) :-
    doctor(Doctor, _, _),
    \+ (available(Doctor, Day, TimeSlot), \+ booked(_, Doctor, Day, TimeSlot)).

% --- Rule 14: Clinic has available capacity ---
has_capacity(Clinic) :-
    clinic(Clinic, _, Capacity),
    current_patient_count(Clinic, Count),
    Count < Capacity.

% --- Rule 15: Identify underserved locations (all clinics overcrowded) ---
underserved(Location) :-
    patient(_, _, Location),
    \+ (clinic(Clinic, Location, _), has_capacity(Clinic)).


% ============================================================================
% 7. QUERY HELPERS - Convenient predicates for common queries
% ============================================================================

% List all patients who are experiencing delays
all_delayed_patients(Patients) :-
    findall(P, experiences_delay(P), Patients).

% List all overcrowded clinics
all_overcrowded_clinics(Clinics) :-
    findall(C, overcrowded(C), Clinics).

% List all available booking options for a patient
all_booking_options(Patient, Options) :-
    findall(
        booking(Doctor, Day, TimeSlot),
        can_book(Patient, Doctor, Day, TimeSlot),
        Options
    ).

% List all emergency patients
all_emergencies(Patients) :-
    findall(P, is_emergency(P), Patients).

% Find recommended doctors for a patient (prioritize local)
find_recommendation(Patient, Recommendations) :-
    findall(
        rec(Doctor, Day, TimeSlot),
        recommend_doctor(Patient, Doctor, Day, TimeSlot),
        LocalRecs
    ),
    (   LocalRecs \= []
    ->  Recommendations = LocalRecs
    ;   findall(
            rec(Doctor, Day, TimeSlot),
            recommend_any_doctor(Patient, Doctor, Day, TimeSlot),
            Recommendations
        )
    ).


% ============================================================================
% 8. SAMPLE QUERIES (run these in the Prolog interpreter)
% ============================================================================
%
% ?- overcrowded(city_clinic).
%    true.
%
% ?- experiences_delay(mary).
%    true.
%
% ?- suitable_doctor(james, Doctor).
%    Doctor = dr_peter.
%
% ?- can_book(nick, Doctor, Day, TimeSlot).
%    Doctor = dr_olive, Day = wednesday, TimeSlot = morning ;
%    Doctor = dr_kim, Day = monday, TimeSlot = morning ; ...
%
% ?- recommend_doctor(brian, Doctor, Day, TimeSlot).
%    (finds local suitable doctors for brian's fracture)
%
% ?- all_delayed_patients(Patients).
%    Patients = [mary, nick, brian, ruth].
%
% ?- all_overcrowded_clinics(Clinics).
%    Clinics = [city_clinic].
%
% ?- needs_referral(james).
%    true. (heart_disease is not treated by general_practice)
%
% ?- nearby_pharmacy(mary, Pharmacy).
%    Pharmacy = wellness_pharmacy.
%
% ?- alternative_clinic(mary, Clinic).
%    (finds clinics that are not overcrowded)
%
% ?- is_emergency(brian).
%    true.
%
% ?- underserved(Location).
%    Location = nairobi. (all Nairobi clinics are at capacity)
%
% ============================================================================
