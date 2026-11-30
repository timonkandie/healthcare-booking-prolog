% FACTS: Residents
resident(finn).
resident(timon).
resident(onesmus).
resident(marion).
resident(lazurus).
resident(kandie).
resident(tenai).

% People requiring Medical Consultation
medicalConsultation(tenai).
medicalConsultation(kandie).
medicalConsultation(onesmus).

% People requiring Professional Advice
professionalAdvice(lazurus).
professionalAdvice(marion).
professionalAdvice(onesmus).


% Rules
problem(X) :- resident(X), (medicalConsultation(X); professionalAdvice(X)).
bothProblems(X) :- resident(X), medicalConsultation(X), professionalAdvice(X).
