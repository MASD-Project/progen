(in-package :hello-world)

;; Basic hello world
(defun hello ()
  (format t "Hello, World!~%"))

;; Function using string library
(defun make-greeting (name)
  (str:concat "Hello, " name "!"))

;; Function to demonstrate HTTP library usage
(defun fetch-data ()
  (format t "Fetching data from httpbin...~%")
  (let ((response (drakma:http-request "http://httpbin.org/get")))
    (format t "Received response of ~A bytes~%" (length response))
    (format t "First 100 characters: ~A~%"
            (subseq (flexi-streams:octets-to-string response)
                    0 (min 100 (length response))))))

;; Function using JSON library - FIXED VERSION
(defun fetch-json-data ()
  (format t "Fetching and parsing JSON data...~%")
  (let* ((response-bytes (drakma:http-request "http://httpbin.org/get"))
         (response-string (flexi-streams:octets-to-string response-bytes)))
    (cl-json:decode-json-from-string response-string)))

;; Main function
(defun main ()
  (hello)
  (format t "~A~%" (make-greeting "Common Lisp Developer"))
  (fetch-data)
  (fetch-json-data))
