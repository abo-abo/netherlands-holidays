;;; dutch-holidays.el --- Netherlands holidays for Emacs calendar  -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Peter Prevos

;; Author: Peter Prevos <peter@prevos.net>
;; URL: https://github.com/pprevos/dutch-holidays
;; Version: 1.0.0
;; Package-Requires: ((emacs "24.3"))
;; Keywords: calendar

;; This file is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation; either version 3, or (at your option)
;; any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; For a full copy of the GNU General Public License
;; see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; Dutch holiday definitions for the Emacs calendar.
;;
;; To use all Dutch holidays (official public holidays and special days):
;;
;;   (setq calendar-holidays holiday-dutch-holidays)
;;
;; Or append to existing calendar holidays:
;;
;;   (setq calendar-holidays (append calendar-holidays holiday-dutch-holidays))
;;
;; If you only want statutory public holidays defined in the
;; Algemene termijnenwet (1964):
;;
;;   (setq calendar-holidays (append calendar-holidays holiday-dutch-official-holidays))

;;; Code:

(eval-when-compile
  (require 'calendar)
  (require 'holidays))

;;;###autoload
(defcustom holiday-dutch-official-holidays
  '((holiday-fixed 1 1 "Nieuwjaarsdag")
    (holiday-easter-etc -2 "Goede Vrijdag")
    (holiday-easter-etc 0 "Eerste Paasdag")
    (holiday-easter-etc 1 "Tweede Paasdag")
    (holiday-sexp
     '(when (>= year 2014)
        (if (zerop (calendar-day-of-week (list 4 27 year)))
            (list 4 26 year)
          (list 4 27 year)))
     "Koningsdag")
    (holiday-fixed 5 5 "Bevrijdingsdag")
    (holiday-easter-etc 39 "Hemelvaartsdag")
    (holiday-easter-etc 49 "Eerste Pinksterdag")
    (holiday-easter-etc 50 "Tweede Pinksterdag")
    (holiday-fixed 12 25 "Eerste Kerstdag")
    (holiday-fixed 12 26 "Tweede Kerstdag"))
  "Official Dutch public holidays defined in the Algemene termijnenwet."
  :type 'sexp
  :group 'holidays)

;;;###autoload
(defcustom holiday-dutch-special-days
  '((holiday-easter-etc -49 "Carnaval")
    (holiday-easter-etc -48 "Carnaval")
    (holiday-easter-etc -47 "Carnaval")
    (holiday-fixed 5 4 "Nationale Dodenherdenking")
    (holiday-float 5 0 2 "Moederdag")
    (holiday-float 6 0 3 "Vaderdag")
    (holiday-fixed 12 5 "Sinterklaasavond"))
  "Special and cultural observance days in the Netherlands."
  :type 'sexp
  :group 'holidays)

;;;###autoload
(defcustom holiday-dutch-holidays
  (append holiday-dutch-official-holidays
          holiday-dutch-special-days)
  "All Dutch holidays and special days."
  :type 'sexp
  :group 'holidays)

(provide 'dutch-holidays)

;;; dutch-holidays.el ends here
