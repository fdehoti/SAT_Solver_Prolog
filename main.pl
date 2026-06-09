dpll([], Assignment, Assignment).

dpll(Formula, _, _) :-
    member([], Formula),
    !,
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
    dpll(Formula, [], Assignment).

unit_clause(Formula, Lit) :-
    member([Lit], Formula).

pure_literal(Formula, Lit) :-
    findall(
        L,
        (
            member(C, Formula),
            member(L, C)
        ),
        Literals
    ),
    member(Lit, Literals),
    negate_literal(Lit, NegLit),
    \+ member(NegLit, Literals).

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