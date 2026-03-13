(load "rules.scm")
(load "simplify.scm")

(define (deriv expr var)

  (cond

    ;; constant
    ((number? expr) 0)

    ;; variable
    ((symbol? expr)
        (if (eq? expr var) 1 0))

    ;; expression
    ((pair? expr)
        (let ((op (car expr))
              (args (cdr expr)))
          (simplify ((get-rule op) args var))))

    (else
        (error "Unknown expression type"))))
