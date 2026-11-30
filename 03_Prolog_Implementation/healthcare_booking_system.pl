% ============================================================================
%  HEALTHCARE BOOKING AND CONSULTATION SYSTEM
%  Knowledge Representation and Reasoning — Prolog Knowledge Base
% ============================================================================
%
%  Problem:
%    Many residents struggle to access timely medical consultations.
%    Local clinics are often overcrowded, causing long waiting times.
%    Small healthcare providers lack efficient booking systems.
%
%  This knowledge base models two related aspects of the problem:
%    Aspect 1 — Patient access and consultation booking.
%    Aspect 2 — Clinic overcrowding and consultation delays.
%
%  Note on AI assistance:
%    AI tools were used to verify and confirm the predicate logic
%    statements that the group had already discussed and drafted,
%    correcting us in areas where our cumulative reasoning contained
%    errors. The domain knowledge and problem selection are entirely
%    the group's own work.
%
% ============================================================================


% ============================================================================
%  SECTION 1: FACTS — Domain Entities
% ============================================================================

% --- 1.1  Patients ---
%  patient(X) : X is a patient who may require medical services.

patient(mary).
patient(james).
patient(nick).
patient(alice).
patient(brian).
patient(grace).

% --- 1.2  Doctors ---
%  doctor(X) : X is a medical doctor who can provide consultations.

doctor(dr_olive).
doctor(dr_peter).
doctor(dr_joy).
doctor(dr_kim).

% --- 1.3  Clinics ---
%  clinic(X) : X is a healthcare clinic.

clinic(city_clinic).
clinic(community_health).
clinic(wellness_center).


% ============================================================================
%  SECTION 2: FACTS — Patient and Doctor Status
% ============================================================================

% --- 2.1  Consultation requirements ---
%  needsConsultation(X) : patient X currently requires a medical consultation.

needsConsultation(mary).
needsConsultation(james).
needsConsultation(nick).
needsConsultation(brian).
needsConsultation(grace).

% --- 2.2  Doctor availability ---
%  available(X) : doctor X is currently available to see patients.

available(dr_olive).
available(dr_peter).
available(dr_kim).


% ============================================================================
%  SECTION 3: FACTS — Clinic Registration and Overcrowding
% ============================================================================

% --- 3.1  Patient registration ---
%  registered(X, Y) : patient X is registered at clinic Y.

registered(mary, city_clinic).
registered(james, city_clinic).
registered(nick, city_clinic).
registered(alice, community_health).
registered(brian, community_health).
registered(grace, wellness_center).

% --- 3.2  Clinic overcrowding status ---
%  overcrowded(X) : clinic X is currently overcrowded beyond its
%                    normal operating capacity.

overcrowded(city_clinic).


% ============================================================================
%  SECTION 4: RULES — Logical Reasoning
% ============================================================================

% --- Rule 1: Booking a doctor ---
%  books(X, Y) : patient X can book doctor Y.
%
%  A patient can book a doctor when ALL of the following hold:
%    (a) X is a patient,
%    (b) X currently needs a consultation,
%    (c) Y is a doctor,
%    (d) Y is currently available.
%
%  Predicate calculus:
%    forall X, Y: books(X, Y) <->
%      patient(X) AND needsConsultation(X) AND doctor(Y) AND available(Y)

books(X, Y) :-
    patient(X),
    needsConsultation(X),
    doctor(Y),
    available(Y).

% --- Rule 2: Accepting a patient ---
%  accept(X) : doctor X is able to accept new patients.
%
%  A doctor can accept patients when the doctor is available.
%
%  Predicate calculus:
%    forall X: accept(X) <-> doctor(X) AND available(X)

accept(X) :-
    doctor(X),
    available(X).

% --- Rule 3: Consultation delay ---
%  delayed(X) : patient X is experiencing a consultation delay.
%
%  A patient experiences a delay when ALL of the following hold:
%    (a) X needs a consultation,
%    (b) X is registered at some clinic Y,
%    (c) clinic Y is overcrowded.
%
%  Predicate calculus:
%    forall X: delayed(X) <->
%      needsConsultation(X) AND exists Y: (registered(X, Y) AND overcrowded(Y))

delayed(X) :-
    needsConsultation(X),
    registered(X, Y),
    overcrowded(Y).

% --- Rule 4: Unaffected patient ---
%  unaffected(X) : patient X needs consultation but is NOT delayed.
%
%  Predicate calculus:
%    forall X: unaffected(X) <->
%      patient(X) AND needsConsultation(X) AND NOT delayed(X)

unaffected(X) :-
    patient(X),
    needsConsultation(X),
    \+ delayed(X).

% --- Rule 5: Clinic has registered patients needing consultation ---
%  clinicHasWaiting(C) : clinic C has at least one registered patient
%                         who needs a consultation.
%
%  Predicate calculus:
%    forall C: clinicHasWaiting(C) <->
%      clinic(C) AND exists X: (registered(X, C) AND needsConsultation(X))

clinicHasWaiting(C) :-
    clinic(C),
    registered(X, C),
    needsConsultation(X).

% --- Rule 6: Patient can be helped ---
%  canBeHelped(X) : patient X can book at least one available doctor.
%
%  Predicate calculus:
%    forall X: canBeHelped(X) <->
%      patient(X) AND needsConsultation(X) AND exists Y: (doctor(Y) AND available(Y))

canBeHelped(X) :-
    patient(X),
    needsConsultation(X),
    doctor(Y),
    available(Y).

% --- Rule 7: Unavailable doctor ---
%  unavailable(X) : doctor X is not currently available.
%
%  Predicate calculus:
%    forall X: unavailable(X) <-> doctor(X) AND NOT available(X)

unavailable(X) :-
    doctor(X),
    \+ available(X).


% ============================================================================
%  SECTION 5: UTILITY PREDICATES — Aggregation Queries
% ============================================================================

% Collect all patients currently experiencing delays.
allDelayed(Patients) :-
    findall(X, delayed(X), Patients).

% Collect all patients who can book a doctor.
allCanBook(Patients) :-
    findall(X, canBeHelped(X), RawList),
    sort(RawList, Patients).

% Collect all available doctors.
allAvailable(Doctors) :-
    findall(X, (doctor(X), available(X)), Doctors).

% Collect all overcrowded clinics.
allOvercrowded(Clinics) :-
    findall(X, overcrowded(X), Clinics).


% ============================================================================
%  END OF KNOWLEDGE BASE
% ============================================================================
