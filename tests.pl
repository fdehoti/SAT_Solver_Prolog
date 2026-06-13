:- consult(main).

test1 :-
    sat([[p,q],[neg(p),r],[neg(q),r]], A),
    write('Test 1 SAT: '), writeln(A).

test2 :-
    \+ sat([[p],[neg(p)]], _),
    writeln('Test 2 UNSAT: OK').

test3 :-
    sat([[p],[neg(p),q]], A),
    write('Test 3 SAT: '), writeln(A).

test4 :-
    sat([[p,q],[p,r]], A),
    write('Test 4 SAT: '), writeln(A).

run_tests :-
    test1,
    test2,
    test3,
    test4.