
patient(mary).
patient(james).
patient(nick).
doctor(peter).
doctor(joy).
doctor(olive).
clinic(center).
needsConsultation(mary).
needsConsultation(james).
needsConsultation(nick).
available(olive).
available(peter).
books(mary,olive).
registered(mary,center).
registered(james,center).
registered(nick,center).
overcrowded(center).



books(X,Y):-patient(X),needsConsultation(X),doctor(Y),available(Y).
accept(X):-doctor(X),available(X).
delayed(X):-needsConsultation(X),registered(X,Y),overcrowded(Y).


