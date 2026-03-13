;; rule table

(define rules '())

(define (put-rule op func)
  (set! rules (cons (cons op func) rules)))

(define (get-rule op)
  (let ((entry (assoc op rules)))
    (if entry
        (cdr entry)
        (error "Unknown operator" op))))


;; SUM RULE
(put-rule '+
  (lambda (args var)
    (list '+
          (deriv (car args) var)
          (deriv (cadr args) var))))


;; PRODUCT RULE
(put-rule '*
  (lambda (args var)
    (let ((u (car args))
          (v (cadr args)))
      (list '+
            (list '* u (deriv v var))
            (list '* v (deriv u var))))))


;; SIN
(put-rule 'sin
  (lambda (args var)
    (let ((u (car args)))
      (list '*
            (list 'cos u)
            (deriv u var)))))


;; COS
(put-rule 'cos
  (lambda (args var)
    (let ((u (car args)))
      (list '*
            -1
            (list '*
                  (list 'sin u)
                  (deriv u var))))))


;; EXP
(put-rule 'exp
  (lambda (args var)
    (let ((u (car args)))
      (list '*
            (list 'exp u)
            (deriv u var)))))


;; LOG
(put-rule 'log
  (lambda (args var)
    (let ((u (car args)))
      (list '*
            (list '/ 1 u)
            (deriv u var)))))
