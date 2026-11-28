;; -*- lexical-binding: t; -*-

;; Remove the menu-bar, tool-bar and vertical-scroll-bar.
;; If you don't want these behaviors, just comment the following
;; lines.
(push '(menu-bar-lines . nil) default-frame-alist)
(push '(tool-bar-lines . nil) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)

;; Add to `load-path' and `custom-theme-load-path'
;; (add-to-list 'load-path "~/Code/archive/fsdx-moonlight-theme/")
(when load-file-name
  (let ((root (file-name-parent-directory (file-name-directory load-file-name))))
    (when (boundp 'load-path)
      (add-to-list 'load-path root))
    (when (boundp 'custom-theme-load-path)
      (add-to-list 'custom-theme-load-path root))))

;; Disabled current theme
(mapc #'disable-theme custom-enabled-themes)

;; Load the theme that you want to try out
(load-theme 'fsdx-moonlight t)
;; (load-theme 'fsdx-solarized-light t)
