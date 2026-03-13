(define (simplify expr)

  (cond

    ((not (pair? expr)) expr)

    ((eq? (car expr) '+)
      (let ((a (simplify (cadr expr)))
            (b (simplify (caddr expr))))
        (cond
          ((equal? a 0) b)
          ((equal? b 0) a)
          (else (list '+ a b)))))

    ((eq? (car expr) '*)
      (let ((a (simplify (cadr expr)))
            (b (simplify (caddr expr))))
        (cond
          ((or (equal? a 0) (equal? b 0)) 0)
          ((equal? a 1) b)
          ((equal? b 1) a)
          (else (list '* a b)))))

    (else expr)))
