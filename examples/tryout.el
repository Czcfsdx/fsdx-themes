;; -*- lexical-binding: t; no-byte-compile: t; -*-

;; Remove the menu-bar, tool-bar and vertical-scroll-bar.
;; If you don't want these behaviors, comment the following
;; lines.
(push '(menu-bar-lines . nil) default-frame-alist)
(push '(tool-bar-lines . nil) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)

;; Add to `load-path' and `custom-theme-load-path'
(when load-file-name
  (let ((root (file-name-parent-directory (file-name-directory load-file-name))))
    (when (boundp 'load-path)
      (add-to-list 'load-path root))
    (when (boundp 'custom-theme-load-path)
      (add-to-list 'custom-theme-load-path root))))

;; Disabled all enabled themes
(mapc #'disable-theme custom-enabled-themes)

;; Load a theme at random
(unless (fboundp 'fsdx-themes-load-random)
    (autoload (function fsdx-themes-load-random) "fsdx-themes"))
(fsdx-themes-load-random)

;; Pick a theme you want to try out and uncomment it to load.
;; Don't forget to comment the randomly loading code above.
;; (load-theme 'fsdx-moonlight t)
;; (load-theme 'fsdx-solarized-light t)
