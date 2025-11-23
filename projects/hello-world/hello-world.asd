(asdf:defsystem :hello-world
  :description "A simple Hello World project"
  :version "1.0.0"
  :author "Your Name"
  :license "MIT"
  :depends-on (:drakma      ; HTTP client
               :cl-json     ; JSON parsing
               :str)        ; String utilities
  :components ((:file "package")
               (:file "hello-world")))
