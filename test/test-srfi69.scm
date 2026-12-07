(require-extension (srfi 64 69))

(test-begin "test-srfi69-vector-hash")
(test-assert
 (integer? (hash (make-vector 8 (greatest-fixnum)))))

(test-end "test-srfi69-vector-hash")

(test-begin "test-srfi69-inexact-real")
(let ((real (string->number "1.5")))
  ;; Inexact real numbers may not be enabled.
  (if real
      (let ((table (make-hash-table)))
        ;; SRFI-69 must not override them.
        (test-assert (inexact? real))
        (test-assert (real? real))
        (test-eqv (string->number "2.0") (expt 4 (string->number "0.5")))
        (for-each (lambda (key)
                    (test-assert (integer? (hash key)))
                    (test-assert (exact? (hash key)))
                    (hash-table-set! table key key)
                    (test-eqv key (hash-table-ref table key)))
                  (map string->number
                       '("1.5" "2.0" "-0.0" "1e300" "+inf.0" "-inf.0"
                         "+nan.0"))))))
(test-end "test-srfi69-inexact-real")
