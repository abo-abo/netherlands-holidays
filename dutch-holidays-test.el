;;; dutch-holidays-test.el --- Tests for dutch-holidays  -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Peter Prevos

;; Author: Peter Prevos <peter@prevos.net>

;;; Commentary:

;; Unit tests for dutch-holidays.el.

;;; Code:

(require 'ert)
(require 'calendar)
(require 'holidays)
(require 'dutch-holidays)

(ert-deftest dutch-holidays-feature-provided ()
  "Ensure `dutch-holidays' feature is provided."
  (should (featurep 'dutch-holidays)))

(ert-deftest dutch-holidays-variables-defined ()
  "Ensure holiday variables are defined and populated."
  (should (boundp 'holiday-dutch-official-holidays))
  (should (boundp 'holiday-dutch-special-days))
  (should (boundp 'holiday-dutch-holidays))
  (should (> (length holiday-dutch-official-holidays) 0))
  (should (> (length holiday-dutch-special-days) 0))
  (should (= (length holiday-dutch-holidays)
             (+ (length holiday-dutch-official-holidays)
                (length holiday-dutch-special-days)))))

(defun dutch-holidays-test--in-year (year)
  "Return holidays in YEAR as an alist mapping holiday name to ((M D Y) ...)."
  (let* ((calendar-holidays holiday-dutch-holidays)
         (d1 (calendar-absolute-from-gregorian (list 1 1 year)))
         (d2 (calendar-absolute-from-gregorian (list 12 31 year)))
         (holidays (holiday-in-range d1 d2)))
    holidays))

(defun dutch-holidays-test--find-date (holiday-name holidays)
  "Find date of HOLIDAY-NAME in HOLIDAYS list."
  (car (rassoc (list holiday-name) holidays)))

(ert-deftest dutch-holidays-dates-2026 ()
  "Test holiday dates for the year 2026."
  (let ((h (dutch-holidays-test--in-year 2026)))
    ;; Official holidays
    (should (member '((1 1 2026) "Nieuwjaarsdag") h))
    (should (member '((4 3 2026) "Goede Vrijdag") h))
    (should (member '((4 5 2026) "Eerste Paasdag") h))
    (should (member '((4 6 2026) "Tweede Paasdag") h))
    (should (member '((4 27 2026) "Koningsdag") h))
    (should (member '((5 5 2026) "Bevrijdingsdag") h))
    (should (member '((5 14 2026) "Hemelvaartsdag") h))
    (should (member '((5 24 2026) "Eerste Pinksterdag") h))
    (should (member '((5 25 2026) "Tweede Pinksterdag") h))
    (should (member '((12 25 2026) "Eerste Kerstdag") h))
    (should (member '((12 26 2026) "Tweede Kerstdag") h))

    ;; Special days
    (should (member '((2 15 2026) "Carnaval") h))
    (should (member '((2 16 2026) "Carnaval") h))
    (should (member '((2 17 2026) "Carnaval") h))
    (should (member '((5 4 2026) "Nationale Dodenherdenking") h))
    (should (member '((5 10 2026) "Moederdag") h))
    (should (member '((6 21 2026) "Vaderdag") h))
    (should (member '((12 5 2026) "Sinterklaasavond") h))))

(ert-deftest dutch-holidays-koningsdag-sunday-shift ()
  "Koningsdag shifts from Sunday April 27 to Saturday April 26."
  ;; 2014: April 27 was Sunday -> celebrated on April 26
  (let ((h2014 (dutch-holidays-test--in-year 2014)))
    (should (member '((4 26 2014) "Koningsdag") h2014))
    (should-not (member '((4 27 2014) "Koningsdag") h2014)))

  ;; 2025: April 27 was Sunday -> celebrated on April 26
  (let ((h2025 (dutch-holidays-test--in-year 2025)))
    (should (member '((4 26 2025) "Koningsdag") h2025))
    (should-not (member '((4 27 2025) "Koningsdag") h2025))))

(ert-deftest dutch-holidays-koningsdag-start-year ()
  "Koningsdag was introduced in 2014 and should not appear before 2014."
  (let ((h2013 (dutch-holidays-test--in-year 2013)))
    (should-not (rassoc '("Koningsdag") h2013))))

(provide 'dutch-holidays-test)

;;; dutch-holidays-test.el ends here
