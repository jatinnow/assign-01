Assignment 01 – Symbolic Differentiation in Scheme

Approach
--------
This program performs symbolic differentiation of mathematical
expressions written in Scheme prefix notation.

Expressions are represented as lists such as:

(+ x 3)
(* x x)
(sin x)

The deriv function recursively applies differentiation rules.
Rules are implemented using a data-directed approach where each
operator has a corresponding differentiation rule stored in a table.

Supported functions:
- Polynomials
- sin, cos
- log
- exp

Simplification rules remove trivial expressions like:
(* x 1) -> x
(+ x 0) -> x


Example Interaction
-------------------

guile> (load "deriv.scm")

guile> (deriv '(+ x 3) 'x)
1

guile> (deriv '(* x x) 'x)
(+ x x)

guile> (deriv '(sin x) 'x)
(cos x)


Pros
----
- Modular rule structure
- Easy to extend with more functions

Cons
----
- Simplification rules are basic
- Complex expressions may remain unsimplified
