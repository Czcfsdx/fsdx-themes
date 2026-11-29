;;; fsdx-themes.el --- Themes by fsdx -*- lexical-binding: t; -*-
;; Copyright (C) 2026 by fsdx
;; Authors: fsdx
;; Package-Requires: ((emacs "31.1"))
;;
;; This program is free software: you can redistribute it and/or
;; modify it under the terms of the GNU General Public License as
;; published by the Free Software Foundation, either version 3 of the
;; License, or (at your option) any later version.
;;
;; This program is distributed in the hope that it will be useful, but
;; WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
;; General Public License for more details.
;;
;; You should have received a copy of the GNU General Public License
;; along with this program. If not, see <http://www.gnu.org/licenses/>
;; -------------------------------------------------------------------
;;; Commentary:
;; fsdx-themes is a package of themes which used by fsdx.
;; -------------------------------------------------------------------

;;; Code:

(require 'color)
(require 'ring-bell-fns)

;;; Color helper functions
(defun fsdx-themes--blend-hex (color1 color2 alpha)
  "Blend COLOR1 and COLOR2 in by a coefficient ALPHA.
COLOR1 and COLOR2 should be hexadecimal string, ALPHA should be between
0.0 and 1.0, inclusive.

Use `color-name-to-rgb' to convert hexadecimal string to RGB list, and
`color-blend' for blending RGB list."
  (let ((color1-rgb (color-name-to-rgb color1))
        (color2-rgb (color-name-to-rgb color2)))
    (apply #'color-rgb-to-hex (color-blend color1-rgb color2-rgb alpha))))

(defun fsdx-themes--darken (color alpha)
  "Darken a COLOR by a coefficient ALPHA.
COLOR should be a hexadecimal string, ALPHA should be between
0.0 and 1.0, inclusive.

See more information in `fsdx-themes--blend-hex'."
  (fsdx-themes--blend-hex color "#000000" (- 1 alpha)))

(defun fsdx-themes--lighten (color alpha)
  "Lighten a COLOR by a coefficient ALPHA.
COLOR should be a hexadecimal string, ALPHA should be between
0.0 and 1.0, inclusive.

See more information in `fsdx-themes--blend-hex'."
  (fsdx-themes--blend-hex color "#FFFFFF" (- 1 alpha)))

;;; Custom ring-bell-function
(defun fsdx-themes--ring-bell-function ()
  "Blink the mode-line red briefly.
See more information in `flash-face-bell-function'"
  (let ((pulse-face-duration 0.15))
    (flash-face-bell-function)))

;;; Randomly load
(defconst fsdx-themes-items
  '(fsdx-moonlight
    fsdx-solarized-light)
  "Symbols of fsdx themes.")

;;;###autoload
(defun fsdx-themes-load-random ()
  "Load a fsdx theme at random."
  (interactive)
  (let ((theme (nth (random (length fsdx-themes-items)) fsdx-themes-items)))
    (load-theme theme :no-confirm)))

;;; Add to custom-theme-load-path
;;;###autoload
(and load-file-name
     (boundp 'custom-theme-load-path)
     (add-to-list 'custom-theme-load-path
                  (file-name-as-directory
                   (file-name-directory load-file-name))))

(provide 'fsdx-themes)
;;; fsdx-themes.el ends here
