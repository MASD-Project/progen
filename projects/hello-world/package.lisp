(defpackage :hello-world
  (:use :cl)
  (:import-from :drakma :http-request)
  (:import-from :cl-json :decode-json-from-string)
  (:import-from :str :concat)
  (:export :main
           :hello
           :fetch-data
           :fetch-json-data
           :make-greeting))

(in-package :hello-world)
