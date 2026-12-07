(require-extension (srfi 64 69))

(test-begin "test-srfi69-vector-hash")
(test-assert
 (integer? (hash (make-vector 8 (greatest-fixnum)))))

(test-end "test-srfi69-vector-hash")
