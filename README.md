# DPLL SAT Solver in Prolog

## Project Description

This project implements a satisfiability checker for propositional logic formulas using the DPLL algorithm.

The solver computes whether a propositional formula in Conjunctive Normal Form (CNF) is satisfiable. If the formula is satisfiable, the program returns an assignment of truth values for all variables.

Current implementation uses standard Prolog predicates and built-in methods, and relies on recursion and backtracking to explore possible assignments.

-----

## Formula Representation
Input: formulas in CNF.
A formula is represented as a list of clauses:
[[p,q],[neg(p),r]]

equivivlanet to

(p ∨ q) ∧ (¬p ∨ r)

### Formula Representation: Literals
Positive literal: p
Negative literal: neg(p)

### Formula Representation: Clauses
Clause is a list of literals: [p,q] which represents "p ∨ q" 

### Formula Representation: Formula
Formula is a list of clauses:
[[p,q],[neg(p),r]]

which represents:

(p ∨ q) ∧ (¬p ∨ r)

-----

## Main Predicate

### sat(+Formula, -Assignment)
Checks whether the formula is satisfiable.

Parameters:

 - `Formula` – CNF formula
 - `Assignment` – satisfying assignment returned by the solver

Example:
?- sat([[p,q],[neg(p),r],[neg(q),r]], A).

Possible output: A = [r,p].

-----

## Predicates Description

### dpll(+Formula, +Assignment, -Result)
Main implementation of the DPLL algorithm.
Responsibilities:

1. Find a satisfied formula.
2. Find contradictions.
3. Apply unit propagation.
4. Apply pure literal elimination.
5. Branch recursively on literals.
6. Backtrack when a branch fails.

### unit_clause(+Formula, -Literal)
Finds a unit clause.
Unit clause contains exactly one literal.

### pure_literal(+Formula, -Literal)
Finds a pure literal.
Literal is pure if its negation does not appear anywhere in the formula.

Example:
[[p,q],[p,r]]

Literal `p` is pure because `neg(p)` never appears.

Assigning a pure literal a truth value cannot make any clause false.

### choose_literal(+Formula, -Literal)
Selects a literal for branching when no simplification rule can be applied.
The implementation chooses the first available literal found in the formula.

### negate_literal(+Literal, -NegatedLiteral)
Outputs the negation of a literal.

### assign_literal(+Literal, +Formula, -NewFormula)
Assigns a truth value to a literal and simplifies the formula.
This predicate:
1. Removes clauses which are already satisfied by the literal.
2. Removes the opposite literal from remaining clauses.

### simplify_formula(+Formula, +Literal, +NegatedLiteral, -Result)
Simplifies formula after assigning a literal.
Satisfied clauses are removed and opposite literals are deleted from the remaining clauses.

### remove_literal(+Literal, +Clause, -NewClause)
Removes all occurrences of a literal from a clause.

Example:
remove_literal(neg(p), [q,neg(p),r], R).

Output:
R = [q,r].

-----

## How the Algorithm Works
The solver repeatedly applies the following steps:
1. Check if all clauses are satisfied.
2. Check if an empty clause exists.
3. Apply unit propagation.
4. Apply pure literal elimination.
5. Choose a branching literal.
6. Try assigning the literal to true.
7. If that fails, try assigning its negation.
8. Continue recursively until SAT or UNSAT is determined.

---

## Example Usage

### Example 1 — Satisfiable Formula

Formula:
(p ∨ q) ∧ (¬p ∨ r) ∧ (¬q ∨ r)

Representation:
[[p,q],[neg(p),r],[neg(q),r]]

Query:
?- sat([[p,q],[neg(p),r],[neg(q),r]], A).

Output: A = [r,p].

### Example 2 — Unsatisfiable Formula

Formula:
p ∧ ¬p

Representation:
[[p],[neg(p)]]

Query:
?- sat([[p],[neg(p)]], A).

Output:
false.

-----

## Running the Program

1. Load the source file:
2. Run a query:
?- sat([[p,q],[neg(p),r]], A).

If a satisfying assignment exists, Prolog returns it.

Otherwise: false(i.e formula is not satisfiable)

## Running tests
1. Load the file tests.pl
2. Run query: run_tests