:- op(500, fy, ~).
:- op(600, xfy, or).
:- op(700, xfy, and).

dpll([], Assignment, Assignment).

dpll(Formula, _, _) :-
    member([], Formula), !,
    fail.

dpll(Formula, Assignment, Result) :-
    unit_clause(Formula, Lit), !,
    assign_literal(Lit, Formula, NewFormula),
    dpll(NewFormula, [Lit | Assignment], Result).

dpll(Formula, Assignment, Result) :-
    pure_literal(Formula, Lit), !,
    assign_literal(Lit, Formula, NewFormula),
    dpll(NewFormula, [Lit | Assignment], Result).

dpll(Formula, Assignment, Result) :-
    choose_literal(Formula, Lit),
    (
        assign_literal(Lit, Formula, F1),
        dpll(F1, [Lit | Assignment], Result)
    ;
        negate_literal(Lit, NegLit),
        assign_literal(NegLit, Formula, F2),
        dpll(F2, [NegLit | Assignment], Result)
    ).

sat(Formula, Assignment) :-
    to_cnf(Formula, CNF),
    dpll(CNF, [], Assignment).

to_cnf(A and B, CNF) :-
    to_cnf(A, C1),
    to_cnf(B, C2),
    append(C1, C2, CNF).

to_cnf(A or B, [Clause]) :-
    or_flatten(A, L1),
    or_flatten(B, L2),
    append(L1, L2, Clause).

to_cnf(~X, [[neg(X)]]) :-
    atom(X).

to_cnf(X, [[X]]) :-
    atom(X).

or_flatten(A or B, Lits) :-
    or_flatten(A, L1),
    or_flatten(B, L2),
    append(L1, L2, Lits).

or_flatten(~X, [neg(X)]) :-
    atom(X).

or_flatten(X, [X]) :-
    atom(X).

unit_clause(Formula, Lit) :-
    member([Lit], Formula).

pure_literal(Formula, Lit) :-
    findall(L, (member(C, Formula), member(L, C)), Lits),
    sort(Lits, Sorted),
    member(Lit, Sorted),
    negate_literal(Lit, NegLit),
    \+ member(NegLit, Sorted).

choose_literal([Clause|_], Lit) :-
    member(Lit, Clause), !.

negate_literal(neg(X), X) :- !.
negate_literal(X, neg(X)).

assign_literal(Lit, Formula, NewFormula) :-
    negate_literal(Lit, NegLit),
    simplify_formula(Formula, Lit, NegLit, NewFormula).

simplify_formula([], _, _, []).

simplify_formula([Clause | Rest], Lit, NegLit, Result) :-
    member(Lit, Clause), !,
    simplify_formula(Rest, Lit, NegLit, Result).

simplify_formula([Clause | Rest], Lit, NegLit, [NewClause | Result]) :-
    remove_literal(NegLit, Clause, NewClause),
    simplify_formula(Rest, Lit, NegLit, Result).

remove_literal(_, [], []).

remove_literal(X, [X|T], R) :-
    !, remove_literal(X, T, R).

remove_literal(X, [H|T], [H|R]) :-
    remove_literal(X, T, R).