:- consult(main).

test1 :-
    sat((p or q) and (~p or r) and (~q or r), A),
    write('Test 1 SAT: '), writeln(A).

test2 :-
    \+ sat(p and ~p, _),
    writeln('Test 2 UNSAT: OK').

test3 :-
    sat(p and (~p or q), A),
    write('Test 3 SAT: '), writeln(A).

test4 :-
    sat((p or q) and (p or r), A),
    write('Test 4 SAT: '), writeln(A).

run_tests :-
    test1,
    test2,
    test3,
    test4.