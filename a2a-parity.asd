(defsystem "a2a-parity"
  :version "0.1.3"
  :description "Interop canary: a2a-protocol vs official Python/Node A2A SDKs"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "a2a-protocol" "0.8.0")
               (:version "a2a-backend-jsonrpc" "0.3.2")
               "rpc-protocol" "rpc-protocol-json"
               "rpc-backend-inprocess"
               "http-protocol"
               "http-backend-async"
               "http-backend-dexador"
               "event-protocol"
               "http-server-protocol"
               "http-server-backend-hunchentoot"
               (:version "parity-harness" "0.1.0")
               "uiop"
               (:version "rove" "0.15.1"))
  :properties (:cl-repo (:ci (:with ("dissect"))))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "catalog")
               (:file "peers")
               (:file "harness")
               (:file "report"))
  :in-order-to ((test-op (test-op "a2a-parity/tests"))))

(defsystem "a2a-parity/tests"
  :depends-on ("a2a-parity" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "catalog")
               (:file "lisp-client")
               (:file "foreign-client"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "a2a-parity tests failed"))))
