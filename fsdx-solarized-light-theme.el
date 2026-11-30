;;; fsdx-solarized-light-theme.el --- A custom solarized-light-theme by fsdx  -*- lexical-binding: t; -*-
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
;; fsdx-solarized-light-theme is inspired by doom-solarized-light-theme,
;; and adds various personal preferences and customization.
;; -------------------------------------------------------------------

;;; Code:

(require 'fsdx-themes)

;;;###autoload
(deftheme fsdx-solarized-light
  "A custom solarized-light theme by fsdx"
  :background-mode 'light
  :family 'fsdx
  :kind 'color-scheme)

;; Colors
(let* ((bg     "#fdf6e3")
       (bg-alt "#eee8d5")
       (fg     "#556b72")
       (fg-alt "#7b8787")
       (base0  "#fffbf0")
       (base1  "#fcf8ed")
       (base2  "#fcf7e8")
       (base3  "#f2e6ce")
       (base4  "#e1dbcd")
       (base5  "#d6d6d6")
       (base6  "#96a7a9")
       (base7  "#788484")
       (base8  "#626c6c")

       (blue          "#268bd2")
       (blue-dark     "#005ca3")
       (blue-light    "#62b3fa")
       (cyan          "#2aa198")
       (cyan-dark     "#007972")
       (cyan-light    "#6fd0c2")
       (green         "#859900")
       (green-dark    "#567000")
       (green-light   "#b1c55b")
       (magenta       "#d33682")
       (magenta-dark  "#9b0055")
       (magenta-light "#ff6ba0")
       (mist          "#6b8580")
       (oat           "#d6d0bf")
       (orange        "#cb4b16")
       (orange-dark   "#932400")
       (orange-light  "#fa7a52")
       (pewter        "#788989")
       (red           "#dc322f")
       (red-dark      "#a20006")
       (red-light     "#ff6d58")
       (slate         "#586e75")
       (teal          "#35a69c")
       (violet        "#6c71c4")
       (violet-dark   "#2e3795")
       (violet-light  "#7f8ced")
       (yellow        "#b58900")
       (yellow-dark   "#816000")
       (yellow-light  "#dfb45a")

       (border-color     oat)
       (comment-color    mist)
       (context-color    pewter)
       (number-color     magenta)
       (vc-add-color     green)
       (vc-change-color  yellow)
       (vc-delete-color  red))

  (custom-theme-set-variables
   'fsdx-solarized-light
   `(frame-brackground-mode (quote light))
   `(flash-face-faces '(mode-line-active))
   `(flash-face-attributes '(:background ,red :foreground ,red))
   `(ring-bell-function #'fsdx-themes--ring-bell-function)
   `(visible-bell t))

  (custom-theme-set-faces
   'fsdx-solarized-light
   ;; Base
   `(cursor              ((t (:background ,blue))))
   `(default             ((t (:background ,bg :foreground ,fg))))
   `(error               ((t (:foreground ,red))))
   `(escape-glyph        ((t (:foreground ,cyan))))
   `(fringe              ((t (:inherit default :foreground ,base4))))
   `(highlight           ((t (:background ,blue :foreground ,base0 :distant-foreground ,base8))))
   `(homoglyph           ((t (:foreground ,teal))))
   `(link                ((t (:foreground ,blue :underline t :weight bold))))
   `(link-visited        ((t (:inherit link :foreground ,magenta))))
   `(match               ((t (:foreground ,green :background ,base0))))
   `(mouse               ((t (:background ,bg :foreground ,fg))))
   `(region              ((t (:background ,oat :extend t :distant-foreground ,(fsdx-themes--darken fg 0.2)))))
   `(secondary-selection ((t (:background ,base4 :extend t))))
   `(shadow              ((t (:foreground ,base5))))
   `(success             ((t (:foreground ,green))))
   `(tooltip             ((t (:background ,bg-alt :foreground ,fg))))
   `(trailing-whitespace ((t (:background ,red))))
   `(warning             ((t (:foreground ,yellow))))

   ;; Font-lock
   `(font-lock-builtin-face              ((t (:foreground ,green))))
   `(font-lock-comment-face              ((t (:foreground ,comment-color))))
   `(font-lock-constant-face             ((t (:foreground ,number-color))))
   `(font-lock-doc-face                  ((t (:inherit font-lock-comment-face))))
   `(font-lock-function-call-face        ((t (:foreground ,fg))))
   `(font-lock-function-name-face        ((t (:foreground ,fg))))
   `(font-lock-keyword-face              ((t (:foreground ,green :weight bold))))
   `(font-lock-negation-char-face        ((t (:inherit font-lock-operator-face))))
   `(font-lock-number-face               ((t (:foreground ,number-color))))
   `(font-lock-operator-face             ((t (:foreground ,fg-alt))))
   `(font-lock-preprocessor-char-face    ((t (:inherit font-lock-preprocessor-face))))
   `(font-lock-preprocessor-face         ((t (:foreground ,fg-alt))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,fg-alt))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,fg-alt))))
   `(font-lock-string-face               ((t (:foreground ,cyan))))
   `(font-lock-type-face                 ((t (:foreground ,fg))))
   `(font-lock-variable-name-face        ((t (:foreground ,fg))))
   `(font-lock-warning-face              ((t (:inherit warning))))

   ;; Minibuffer
   `(minibuffer-prompt      ((t (:foreground ,blue))))
   `(minibuffer-nonselected ((t (:inherit error :weight bold))))

   ;; Modeline / Headline
   `(mode-line             ((t (:background ,(fsdx-themes--darken bg 0.05) :foreground ,fg :box (:line-width 1 :color ,(fsdx-themes--darken bg 0.05))))))
   `(mode-line-active      ((t (:inherit mode-line))))
   `(mode-line-highlight   ((t (:inherit highlight))))
   `(mode-line-inactive    ((t (:background ,(fsdx-themes--darken bg 0.02) :foreground ,base6 :box (:line-width 1 :color ,(fsdx-themes--darken bg 0.02))))))
   `(header-line           ((t (:inherit mode-line))))
   `(header-line-active    ((t (:inherit header-line))))
   `(header-line-inactive  ((t (:inherit mode-line-inactive))))
   `(header-line-highlight ((t (:inherit mode-line-highlight))))

    ;; tab-line/tab-bar (Emacs 27+)
   `(tab-bar                    ((t (:background ,bg-alt :foreground ,bg-alt))))
   `(tab-bar-tab                ((t (:background ,bg :foreground ,fg))))
   `(tab-bar-tab-group-current  ((t (:inherit tab-bar-tab))))
   `(tab-bar-tab-group-inactive ((t (:inherit tab-bar-tab-inactive))))
   `(tab-bar-tab-highlight      ((t (:inherit highlight))))
   `(tab-bar-tab-inactive       ((t (:background ,bg-alt :foreground ,fg-alt))))
   `(tab-bar-tab-ungrouped      ((t (:inherit tab-bar-tab-inactive))))
   `(tab-line                   ((t (:inherit tab-bar))))
   `(tab-line-highlight         ((t (:inherit highlight))))
   `(tab-line-tab               ((t (:inherit tab-bar-tab-inactive))))
   `(tab-line-tab-current       ((t (:inherit tab-bar-tab))))
   `(tab-line-tab-inactive      ((t (:inherit tab-bar-tab-inactive))))

   ;; Help & Document
   ;;;; Help
   `(help-for-help-header ((t (:weight bold))))
   `(help-key-binding     ((t (:foreground ,green :background ,bg-alt :box (:line-width 1 :color ,border-color)))))

   ;;;; Info
   `(info-node      ((t (:foreground ,green :weight bold))))
   `(info-title-1   ((t (:inherit outline-1))))
   `(info-title-2   ((t (:inherit outline-2))))
   `(info-title-3   ((t (:inherit outline-3))))
   `(info-title-4   ((t (:inherit outline-4))))
   `(info-menu-star ((t (:foreground ,orange))))

   ;;;; Marginalia
   `(marginalia-documentation   ((t (:inherit font-lock-doc-face))))
   `(marginalia-file-priv-dir   ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-exec  ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-link  ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-no    ((t (:inherit shadow))))
   `(marginalia-file-priv-other ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-rare  ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-read  ((t (:foreground ,fg-alt))))
   `(marginalia-file-priv-write ((t (:foreground ,fg-alt))))
   `(marginalia-lighter         ((t (:inherit font-lock-constant-face))))
   `(marginalia-number          ((t (:inherit font-lock-number-face))))

   ;;;; Man
   `(Man-overstrike ((t (:inherit bold :foreground ,green))))
   `(Man-underline  ((t (:inherit underline :foreground ,blue))))

   ;;;; Woman
   `(woman-addition ((t (:foreground ,orange))))
   `(woman-bold     ((t (:inherit Man-overstrike))))
   `(woman-italic   ((t (:inherit Man-underline))))

   ;; Transient
   `(transient-disabled-suffix ((t (:inherit error :weight bold))))
   `(transient-enabled-suffix  ((t (:inherit success :weight bold))))
   `(transient-higher-level    ((t (:box (:line-width 1 :style nil :color ,base5)))))
   `(transient-key             ((t (:foreground ,green))))
   `(transient-key-exit        ((t (:inherit transient-key :foreground ,magenta))))
   `(transient-key-noop        ((t (:inherit transient-key :foreground ,base5))))
   `(transient-key-recurse     ((t (:inherit transient-key :foreground ,violet))))
   `(transient-key-return      ((t (:inherit transient-key :foreground ,red))))
   `(transient-key-stack       ((t (:inherit transient-key :foreground ,blue))))
   `(transient-key-stay        ((t (:inherit transient-key :foreground ,teal))))
   `(transient-mismatched-key  ((t (:box (:line-width 1 :style nil :color ,red)))))
   `(transient-nonstandard-key ((t (:box (:line-width 1 :style nil :color ,yellow)))))

   ;; Widget
   `(widget-button            ((t (:background ,bg :foreground ,blue :box (:line-width 1 :style nil)))))
   `(widget-button-pressed    ((t (:background ,blue :foreground ,bg :box (:line-width 1 :style nil)))))
   `(widget-documentation     ((t (:inherit font-lock-doc-face))))
   `(widget-field             ((t (:inherit widget-single-line-field :box (:line-width -1 :color ,border-color) :extend t))))
   `(widget-single-line-field ((t (:background ,base3 :distant-foreground ,bg))))

   ;; Customize
   `(custom-button                  ((t (:inherit widget-button))))
   `(custom-button-mouse            ((t (:inherit custom-button :background ,bg-alt))))
   `(custom-button-pressed          ((t (:inherit widget-button-pressed))))
   `(custom-button-pressed-unraised ((t (:inherit widget-button-pressed))))
   `(custom-button-unraised         ((t (:inherit widget-button))))
   `(custom-changed                 ((t (:foreground ,blue))))
   `(custom-comment                 ((t (:inherit font-lock-comment-face))))
   `(custom-comment-tag             ((t (:inherit custom-comment :weight bold))))
   `(custom-modified                ((t (:inherit custom-changed))))
   `(custom-group-tag               ((t (:foreground ,blue :weight bold))))
   `(custom-group-tag-1             ((t (:inherit custom-group-tag :weight normal))))
   `(custom-group-subtitle          ((t (:inherit default :weight bold))))
   `(custom-invalid                 ((t (:foreground ,red))))
   `(custom-rogue                   ((t (:inherit default :strike-through t))))
   `(custom-saved                   ((t (:foreground ,teal))))
   `(custom-set                     ((t (:foreground ,magenta))))
   `(custom-state                   ((t (:foreground ,teal))))
   `(custom-themed                  ((t (:foreground ,magenta))))
   `(custom-variable-button         ((t (:inherit custom-button-unraised :foreground ,teal))))
   `(custom-variable-tag            ((t (:foreground ,green :weight bold))))
   `(custom-variable-obsolete       ((t (:inherit shadow :strike-through t))))
   `(custom-visibility              ((t (:inherit link))))

    ;; Line numbers
    ;;;; 1. Line number faces must explicitly disable its text style attributes
    ;;;;    because nearby faces may "bleed" into the line numbers otherwise.
    ;;;; 2. All other line number plugin faces should &inherit from these.
    `(line-number ((t (:inherit default :background ,(fsdx-themes--darken bg 0.02) :foreground ,base6 :distant-foreground unspecified :weight normal :slant unspecified :underline unspecified :strike-through unspecified))))
    `(line-number-current-line ((t (:inherit default :background ,(fsdx-themes--darken bg 0.02) :foreground ,number-color :distant-foreground unspecified :weight bold :slant unspecified :underline unspecified :strike-through unspecified))))

   ;; Isearch
   `(lazy-highlight ((t (:background ,(fsdx-themes--blend-hex bg blue 0.7) :foreground ,fg))))
   `(isearch        ((t (:inherit lazy-highlight :weight bold))))
   `(isearch-fail   ((t (:background ,red :foreground ,bg))))
   `(query-replace  ((t (:inherit lazy-highlight))))

   ;; Hl-line
   `(hl-line             ((t (:background ,base3 :extend t))))

   ;; Show Paren
   `(show-paren-match    ((t (:background ,bg :foreground ,fg :underline t :weight bold))))
   `(show-paren-mismatch ((t (:inherit show-paren-match :foreground ,red))))

   ;; Flymake
   `(flymake-error   ((t (:underline (:style wave :color ,red)))))
   `(flymake-note    ((t (:underline (:style wave :color ,green)))))
   `(flymake-warning ((t (:underline (:style wave :color ,yellow)))))

   ;; Flyspell
   `(flyspell-duplicate ((t (:underline (:style wave :color ,yellow)))))
   `(flyspell-incorrect ((t (:underline (:style wave :color ,red)))))

   ;; Window Divider
   `(window-divider             ((t (:inherit vertical-border))))
   `(window-divider-first-pixel ((t (:inherit window-divider))))
   `(window-divider-last-pixel  ((t (:inherit window-divider))))
   `(vertical-border            ((t (:foreground ,border-color))))

   ;; Message
   `(message-cited-text        ((t (:inherit message-cited-text-1))))
   `(message-cited-text-1      ((t (:foreground ,blue))))
   `(message-cited-text-2      ((t (:foreground ,green))))
   `(message-cited-text-3      ((t (:foreground ,magenta))))
   `(message-cited-text-4      ((t (:foreground ,teal))))
   `(message-header-cc         ((t (:foreground ,(fsdx-themes--darken green 0.15)))))
   `(message-header-name       ((t (:foreground ,blue))))
   `(message-header-newsgroups ((t (:foreground ,yellow))))
   `(message-header-other      ((t (:foreground ,green))))
   `(message-header-subject    ((t (:inherit message-header-other :weight bold))))
   `(message-header-to         ((t (:inherit message-header-other :weight bold))))
   `(message-header-xheader    ((t (:foreground ,fg-alt))))
   `(message-mml               ((t (:foreground ,context-color))))
   `(message-separator         ((t (:foreground ,context-color))))

   ;; Package
   `(package-status-available ((t (:foreground ,cyan))))
   `(package-status-built-in  ((t (:inherit font-lock-comment-face))))
   `(package-status-external  ((t (:inherit package-status-held))))
   `(package-status-installed ((t (:foreground ,fg))))
   `(package-status-new       ((t (:inherit package-status-available))))

   ;; Ansi-Color
   `(ansi-color-black          ((t (:background ,bg :foreground ,bg))))
   `(ansi-color-blue           ((t (:background ,blue :foreground ,blue))))
   `(ansi-color-bright-black   ((t (:background ,base4 :foreground ,base4))))
   `(ansi-color-bright-blue    ((t (:background ,blue-light :foreground ,blue-light))))
   `(ansi-color-bright-cyan    ((t (:background ,cyan-light :foreground ,cyan-light))))
   `(ansi-color-bright-green   ((t (:background ,green-light :foreground ,green-light))))
   `(ansi-color-bright-magenta ((t (:background ,magenta-light :foreground ,magenta-light))))
   `(ansi-color-bright-red     ((t (:background ,red-light :foreground ,red-light))))
   `(ansi-color-bright-white   ((t (:background ,base8 :foreground ,base8))))
   `(ansi-color-bright-yellow  ((t (:background ,yellow-light :foreground ,yellow-light))))
   `(ansi-color-cyan           ((t (:background ,cyan :foreground ,cyan))))
   `(ansi-color-green          ((t (:background ,green :foreground ,green))))
   `(ansi-color-magenta        ((t (:background ,magenta :foreground ,magenta))))
   `(ansi-color-red            ((t (:background ,red :foreground ,red))))
   `(ansi-color-white          ((t (:background ,fg :foreground ,fg))))
   `(ansi-color-yellow         ((t (:background ,yellow :foreground ,yellow))))

   ;; eshell
   `(eshell-ls-archive    ((t (:foreground ,magenta))))
   `(eshell-ls-backup     ((t (:foreground ,yellow))))
   `(eshell-ls-clutter    ((t (:foreground ,red))))
   `(eshell-ls-directory  ((t (:foreground ,blue))))
   `(eshell-ls-executable ((t (:foreground ,green))))
   `(eshell-ls-missing    ((t (:foreground ,red))))
   `(eshell-ls-product    ((t (:foreground ,orange))))
   `(eshell-ls-readonly   ((t (:foreground ,orange))))
   `(eshell-ls-special    ((t (:foreground ,violet))))
   `(eshell-ls-symlink    ((t (:foreground ,cyan))))
   `(eshell-ls-unreadable ((t (:foreground ,base5))))
   `(eshell-prompt        ((t (:foreground ,blue :weight bold))))

   ;; hi-lock
   `(hi-aquamarine ((t (:background ,cyan :foreground ,bg))))
   `(hi-blue       ((t (:background ,blue :foreground ,bg))))
   `(hi-blue-b     ((t (:background ,blue :foreground ,bg :weight bold))))
   `(hi-green      ((t (:background ,green :foreground ,bg))))
   `(hi-green-b    ((t (:background ,green :foreground ,bg :weight bold))))
   `(hi-pink       ((t (:background ,magenta :foreground ,bg))))
   `(hi-red-b      ((t (:background ,red :foreground ,bg :weight bold))))
   `(hi-salmon     ((t (:background ,orange :foreground ,bg))))
   `(hi-yellow     ((t (:background ,yellow :foreground ,bg))))

   ;; Posframe
   `(transient-posframe        ((t (:inherit tooltip))))
   `(transient-posframe-border ((t (:background ,border-color))))

   ;; Eldoc-box
   `(eldoc-box-body   ((t (:inherit tooltip))))
   `(eldoc-box-border ((t (:background ,border-color))))

   ;; Nerd Icons
   ;;;; for maroon and silver colors, use default
   `(nerd-icons-blue                ((t (:foreground ,blue))))
   `(nerd-icons-blue-alt            ((t (:foreground ,blue))))
   `(nerd-icons-cyan                ((t (:foreground ,cyan))))
   `(nerd-icons-cyan-alt            ((t (:foreground ,teal))))
   `(nerd-icons-dblue               ((t (:foreground ,blue-dark))))
   `(nerd-icons-dcyan               ((t (:foreground ,cyan-dark))))
   `(nerd-icons-dgreen              ((t (:foreground ,green-dark))))
   `(nerd-icons-dorange             ((t (:foreground ,orange-dark))))
   `(nerd-icons-dpink               ((t (:foreground ,magenta-dark))))
   `(nerd-icons-dpurple             ((t (:foreground ,violet-dark))))
   `(nerd-icons-dred                ((t (:foreground ,red-dark))))
   `(nerd-icons-dyellow             ((t (:foreground ,yellow-dark))))
   `(nerd-icons-green               ((t (:foreground ,green))))
   `(nerd-icons-lblue               ((t (:foreground ,blue-light))))
   `(nerd-icons-lcyan               ((t (:foreground ,cyan-light))))
   `(nerd-icons-lgreen              ((t (:foreground ,green-light))))
   `(nerd-icons-lorange             ((t (:foreground ,orange-light))))
   `(nerd-icons-lpink               ((t (:foreground ,magenta-light))))
   `(nerd-icons-lpurple             ((t (:foreground ,violet-light))))
   `(nerd-icons-lred                ((t (:foreground ,red-light))))
   `(nerd-icons-lyellow             ((t (:foreground ,yellow-light))))
   `(nerd-icons-orange              ((t (:foreground ,orange))))
   `(nerd-icons-pink                ((t (:foreground ,magenta))))
   `(nerd-icons-purple              ((t (:foreground ,violet))))
   `(nerd-icons-purple-alt          ((t (:foreground ,violet))))
   `(nerd-icons-red                 ((t (:foreground ,red))))
   `(nerd-icons-red-alt             ((t (:foreground ,red))))
   `(nerd-icons-yellow              ((t (:foreground ,yellow))))
   ;;;; Nerd-Icons Completion
   `(nerd-icons-completion-dir-face ((t (:foreground ,teal))))

   ;; Completions
   ;;;; General Completions
   `(completions-annotations      ((t (:foreground ,fg-alt))))
   `(completions-common-part      ((t (:foreground ,fg :weight bold))))
   `(completions-first-difference ((t (:foreground ,red))))
   `(read-multiple-choice-face    ((t (:foreground ,fg-alt :weight bold))))

   ;;;; Completion Preview
   `(completion-preview-exact     ((t (:inherit completion-preview-common :underline ,fg))))
   `(completion-preview-highlight ((t (:inherit highlight :slant italic))))
   `(completion-preview           ((t (:inherit shadow :slant italic))))

   ;;;; Ido
   `(ido-first-match ((t (:foreground ,blue))))
   `(ido-indicator   ((t (:foreground ,red :background ,bg))))
   `(ido-only-match  ((t (:foreground ,green))))
   `(ido-subdir      ((t (:foreground ,teal))))

   ;;;; Vertico
   `(vertico-current         ((t (:inherit hl-line))))
   `(vertico-group-separator ((t (:inherit vertico-group-title :strike-through t))))
   `(vertico-group-title     ((t (:foreground ,context-color))))
   `(vertico-multiline       ((t (:foreground ,context-color))))
   `(vertico-quick1          ((t (:background ,red :foreground ,bg :distant-foreground ,fg :weight bold))))
   `(vertico-quick2          ((t (:inherit vertico-quick1 :background ,blue))))

   ;;;; Orderless
   `(orderless-match-face-0 ((t (:background ,(fsdx-themes--blend-hex blue bg 0.1) :foreground ,(fsdx-themes--blend-hex blue fg 0.6) :weight bold))))
   `(orderless-match-face-1 ((t (:background ,(fsdx-themes--blend-hex green bg 0.1) :foreground ,(fsdx-themes--blend-hex green fg 0.6) :weight bold))))
   `(orderless-match-face-2 ((t (:background ,(fsdx-themes--blend-hex magenta bg 0.1) :foreground ,(fsdx-themes--blend-hex magenta fg 0.6) :weight bold))))
   `(orderless-match-face-3 ((t (:background ,(fsdx-themes--blend-hex yellow bg 0.1) :foreground ,(fsdx-themes--blend-hex yellow fg 0.6) :weight bold))))

   ;;;; Corfu
   `(corfu-bar     ((t (:background ,mist))))
   `(corfu-border  ((t (:background ,border-color))))
   `(corfu-current ((t (:background ,bg :foreground ,fg))))
   `(corfu-default ((t (:inherit tooltip))))
   `(corfu-indexed ((t (:inherit corfu-default))))
   `(corfu-quick1  ((t (:background ,red :foreground ,bg :distant-foreground ,fg :weight bold))))
   `(corfu-quick2  ((t (:inherit corfu-quick1 :background ,blue))))

   ;; Consult
   `(consult-file                ((t (:foreground ,fg))))
   `(consult-grep-context        ((t (:foreground ,context-color))))
   `(consult-help                ((t (:foreground ,context-color))))
   `(consult-line-number         ((t (:foreground ,number-color))))
   `(consult-line-number-wrapped ((t (:inherit consult-line-number-prefix))))

   ;; Embark
   `(embark-collect-group-separator ((t (:inherit vertico-group-title :strike-through t))))
   `(embark-collect-group-title     ((t (:foreground ,context-color))))

   ;; Dired
   ;;;; Dired-mode
   `(dired-broken-symlink ((t (:inherit dired-symlink :foreground ,red))))
   `(dired-directory      ((t (:foreground ,fg))))
   `(dired-flagged        ((t (:background ,(fsdx-themes--blend-hex red bg 0.2) :foreground ,red))))
   `(dired-header         ((t (:foreground ,blue :weight bold))))
   `(dired-ignored        ((t (:inherit shadow))))
   `(dired-mark           ((t (:foreground ,fg))))
   `(dired-marked         ((t (:background ,(fsdx-themes--blend-hex yellow bg 0.2) :foreground ,yellow))))
   `(dired-perm-write     ((t (:foreground ,cyan))))
   `(dired-symlink        ((t (:underline t))))

   ;;;; Diredfl
   `(diredfl-autofile-name          ((t (:inherit shadow))))
   `(diredfl-compressed-file-name   ((t (:inherit diredfl-file-name))))
   `(diredfl-compressed-file-suffix ((t (:inherit diredfl-file-suffix))))
   `(diredfl-date-time              ((t (:foreground ,teal))))
   `(diredfl-deletion               ((t (:inherit diredfl-deletion-file-name :weight bold))))
   `(diredfl-deletion-file-name     ((t (:inherit dired-flagged))))
   `(diredfl-dir-heading            ((t (:inherit dired-header))))
   `(diredfl-dir-name               ((t (:inherit dired-directory))))
   `(diredfl-dir-priv               ((t (:foreground ,fg-alt))))
   `(diredfl-exec-priv              ((t (:foreground ,fg-alt))))
   `(diredfl-executable-tag         ((t (:foreground ,fg))))
   `(diredfl-file-name              ((t (:foreground ,fg))))
   `(diredfl-file-suffix            ((t (:foreground ,fg-alt))))
   `(diredfl-flag-mark              ((t (:inherit diredfl-flag-mark-line :weight bold))))
   `(diredfl-flag-mark-line         ((t (:inherit dired-marked))))
   `(diredfl-ignored-file-name      ((t (:inherit dired-ignored))))
   `(diredfl-link-priv              ((t (:foreground ,fg-alt))))
   `(diredfl-no-priv                ((t (:inherit shadow))))
   `(diredfl-number                 ((t (:foreground ,number-color))))
   `(diredfl-other-priv             ((t (:foreground ,fg-alt))))
   `(diredfl-rare-priv              ((t (:foreground ,fg-alt))))
   `(diredfl-read-priv              ((t (:foreground ,fg-alt))))
   `(diredfl-symlink                ((t (:inherit dired-symlink))))
   `(diredfl-tagged-autofile-name   ((t (:inherit diredfl-autofile-name))))
   `(diredfl-write-priv             ((t (:foreground ,fg-alt))))

   ;; Version Control
   ;;;; Magit
   `(magit-bisect-bat                  ((t (:foreground ,red))))
   `(magit-bisect-good                 ((t (:foreground ,green))))
   `(magit-bisect-skip                 ((t (:foreground ,yellow))))
   `(magit-blame-date                  ((t (:inherit magit-log-date))))
   `(magit-blame-hash                  ((t (:inherit magit-hash))))
   `(magit-blame-highlight             ((t (:background ,bg-alt :foreground ,cyan :extend t))))
   `(magit-blame-name                  ((t (:inherit magit-log-author))))
   `(magit-branch-current              ((t (:inherit magit-branch-local :underline t))))
   `(magit-branch-local                ((t (:foreground ,blue))))
   `(magit-branch-remote               ((t (:foreground ,green))))
   `(magit-cherry-equivalent           ((t (:foreground ,violet))))
   `(magit-cherry-unmatched            ((t (:foreground ,cyan))))
   `(magit-diff-added                  ((t (:background ,(fsdx-themes--blend-hex vc-add-color bg 0.1) :foreground ,(fsdx-themes--darken vc-add-color 0.2) :extend t))))
   `(magit-diff-added-highlight        ((t (:inherit diff-added))))
   `(magit-diff-added-indicator        ((t (:inherit diff-indicator-added))))
   `(magit-diff-base                   ((t (:background ,(fsdx-themes--blend-hex vc-change-color bg 0.1) :foreground ,(fsdx-themes--darken vc-change-color 0.2) :extend t))))
   `(magit-diff-base-heading           ((t (:background ,vc-change-color :foreground ,bg))))
   `(magit-diff-base-highlight         ((t (:inherit diff-changed))))
   `(magit-diff-context                ((t (:inherit shadow))))
   `(magit-diff-context-highlight      ((t (:inherit diff-context))))
   `(magit-diff-file-heading           ((t (:background ,bg :foreground ,fg :weight bold :extend t))))
   `(magit-diff-file-heading-selection ((t (:inherit magit-diff-file-heading :foreground ,green))))
   `(magit-diff-hunk-heading           ((t (:background ,bg :foreground ,cyan :extend t))))
   `(magit-diff-hunk-heading-highlight ((t (:inherit magit-diff-hunk-heading :background ,bg-alt))))
   `(magit-diff-hunk-heading-selection ((t (:inherit magit-diff-hunk-heading-highlight :foreground ,violet))))
   `(magit-diff-lines-boundary         ((t (:background ,blue))))
   `(magit-diff-lines-heading          ((t (:inherit magit-diff-hunk-heading-selection))))
   `(magit-diff-our-heading            ((t (:background ,vc-delete-color :foreground ,bg))))
   `(magit-diff-removed                ((t (:background ,(fsdx-themes--blend-hex vc-delete-color bg 0.1) :foreground ,(fsdx-themes--darken vc-delete-color 0.2) :extend t))))
   `(magit-diff-removed-highlight      ((t (:inherit diff-removed))))
   `(magit-diff-removed-indicator      ((t (:inherit diff-indicator-removed))))
   `(magit-diff-their-heading          ((t (:background ,vc-add-color :foreground ,bg))))
   `(magit-diffstat-added              ((t (:foreground ,vc-add-color))))
   `(magit-diffstat-removed            ((t (:foreground ,vc-delete-color))))
   `(magit-dimmed                      ((t (:inherit shadow))))
   `(magit-hash                        ((t (:foreground ,context-color))))
   `(magit-header-line                 ((t (:inherit header-line))))
   `(magit-header-line-log-select      ((t (:inherit magit-header-line))))
   `(magit-keyword                     ((t (:inherit font-lock-keyword-face))))
   `(magit-log-author                  ((t (:foreground ,violet))))
   `(magit-log-date                    ((t (:foreground ,green))))
   `(magit-log-graph                   ((t (:foreground ,fg))))
   `(magit-process-ng                  ((t (:inherit error))))
   `(magit-process-ok                  ((t (:inherit success))))
   `(magit-reflog-amend                ((t (:foreground ,cyan))))
   `(magit-reflog-checkout             ((t (:foreground ,blue))))
   `(magit-reflog-cherry-pick          ((t (:foreground ,violet))))
   `(magit-reflog-commit               ((t (:foreground ,green))))
   `(magit-reflog-merge                ((t (:foreground ,green))))
   `(magit-reflog-other                ((t (:foreground ,cyan))))
   `(magit-reflog-rebase               ((t (:foreground ,magenta))))
   `(magit-reflog-remote               ((t (:foreground ,blue))))
   `(magit-reflog-reset                ((t (:foreground ,red))))
   `(magit-refname                     ((t (:foreground ,context-color))))
   `(magit-section-heading             ((t (:foreground ,blue :extend t :weight bold))))
   `(magit-section-heading-selection   ((t (:inherit magit-section-heading :foreground ,green))))
   `(magit-section-highlight           ((t (:inherit hl-line))))
   `(magit-section-secondary-heading   ((t (:inherit magit-section-heading :foreground ,magenta))))
   `(magit-sequence-drop               ((t (:foreground ,red))))
   `(magit-sequence-head               ((t (:foreground ,blue))))
   `(magit-sequence-part               ((t (:foreground ,orange))))
   `(magit-sequence-stop               ((t (:foreground ,green))))
   `(magit-signature-bad               ((t (:inherit error :weight bold))))
   `(magit-signature-error             ((t (:inherit error))))
   `(magit-signature-expired           ((t (:foreground ,orange))))
   `(magit-signature-good              ((t (:inherit success))))
   `(magit-signature-revoked           ((t (:foreground ,violet))))
   `(magit-signature-untrusted         ((t (:foreground ,yellow))))
   `(magit-tag                         ((t (:foreground ,cyan))))

   ;; Diffs
   ;;;; Diff-mode
   `(diff-added               ((t (:background ,(fsdx-themes--blend-hex vc-add-color bg 0.2) :foreground ,vc-add-color :weight bold :extend t))))
   `(diff-changed             ((t (:background ,(fsdx-themes--blend-hex vc-change-color bg 0.2) :foreground ,vc-change-color :weight bold :extend t))))
   `(diff-changed-unspecified ((t (:inherit diff-changed :background ,bg))))
   `(diff-context             ((t (:background ,bg-alt :foreground ,context-color :extend t))))
   `(diff-file-header         ((t (:inherit diff-header :weight bold))))
   `(diff-header              ((t (:background ,bg :foreground ,fg :extend t))))
   `(diff-hunk-header         ((t (:background ,bg :foreground ,cyan :extend t))))
   `(diff-indicator-added     ((t (:inherit diff-added))))
   `(diff-indicator-changed   ((t (:inherit diff-changed))))
   `(diff-indicator-removed   ((t (:inherit diff-removed))))
   ;;;; Can't use `:inverse-video' because it will inverse the font-lock-*-face when `diff-font-lock-syntax' is not-nil.
   `(diff-refine-added        ((t (:background ,vc-add-color :foreground ,(fsdx-themes--blend-hex vc-add-color bg 0.2) :extend t))))
   `(diff-refine-changed      ((t (:background ,vc-change-color :foreground ,(fsdx-themes--blend-hex vc-change-color bg 0.2) :extend t))))
   `(diff-refine-removed      ((t (:background ,vc-delete-color :foreground ,(fsdx-themes--blend-hex vc-delete-color bg 0.2) :extend t))))
   `(diff-removed             ((t (:background ,(fsdx-themes--blend-hex vc-delete-color bg 0.2) :foreground ,vc-delete-color :weight bold :extend t))))

   ;;;; Ediff
   `(ediff-current-diff-A        ((t (:inherit diff-removed))))
   `(ediff-current-diff-Ancestor ((t (:inherit diff-changed))))
   `(ediff-current-diff-B        ((t (:inherit diff-added))))
   `(ediff-current-diff-C        ((t (:inherit diff-changed))))
   `(ediff-even-diff-A           ((t (:inherit hl-line))))
   `(ediff-even-diff-Ancestor    ((t (:inherit ediff-even-diff-A))))
   `(ediff-even-diff-B           ((t (:inherit ediff-even-diff-A))))
   `(ediff-even-diff-C           ((t (:inherit ediff-even-diff-A))))
   `(ediff-fine-diff-A           ((t (:inherit diff-refine-removed))))
   `(ediff-fine-diff-Ancestor    ((t (:inherit diff-refine-changed))))
   `(ediff-fine-diff-B           ((t (:inherit diff-refine-added))))
   `(ediff-fine-diff-C           ((t (:inherit diff-refine-changed))))
   `(ediff-odd-diff-A            ((t (:inherit ediff-even-diff-A))))
   `(ediff-odd-diff-Ancestor     ((t (:inherit ediff-even-diff-A))))
   `(ediff-odd-diff-B            ((t (:inherit ediff-even-diff-A))))
   `(ediff-odd-diff-C            ((t (:inherit ediff-even-diff-A))))

   ;; Smerge
   `(smerge-base            ((t (:inherit diff-changed))))
   `(smerge-lower           ((t (:inherit diff-added))))
   `(smerge-markers         ((t (:background ,bg-alt :foreground ,bg :distant-foreground ,fg :weight bold))))
   `(smerge-refined-added   ((t (:inherit diff-refine-added))))
   `(smerge-refined-changed ((t (:inherit diff-refine-changed))))
   `(smerge-refined-removed ((t (:inherit diff-refine-removed))))
   `(smerge-upper           ((t (:inherit diff-removed))))

   ;; Symbol-Overlay
   `(symbol-overlay-default-face ((t (:background ,slate :foreground ,bg))))
   `(symbol-overlay-face-1       ((t (:background ,red :foreground ,bg))))
   `(symbol-overlay-face-2       ((t (:background ,orange :foreground ,bg))))
   `(symbol-overlay-face-3       ((t (:background ,green :foreground ,bg))))
   `(symbol-overlay-face-4       ((t (:background ,yellow :foreground ,bg))))
   `(symbol-overlay-face-5       ((t (:background ,blue :foreground ,bg))))
   `(symbol-overlay-face-6       ((t (:background ,violet :foreground ,bg))))
   `(symbol-overlay-face-7       ((t (:background ,magenta :foreground ,bg))))
   `(symbol-overlay-face-8       ((t (:background ,cyan :foreground ,bg))))

   ;; Rainbow Delimiters
   `(rainbow-delimiters-base-error-face ((t (:inherit show-paren-mismatch))))
   `(rainbow-delimiters-depth-1-face    ((t (:foreground ,red))))
   `(rainbow-delimiters-depth-2-face    ((t (:foreground ,orange))))
   `(rainbow-delimiters-depth-3-face    ((t (:foreground ,green))))
   `(rainbow-delimiters-depth-4-face    ((t (:foreground ,yellow))))
   `(rainbow-delimiters-depth-5-face    ((t (:foreground ,blue))))
   `(rainbow-delimiters-depth-6-face    ((t (:foreground ,violet))))
   `(rainbow-delimiters-depth-7-face    ((t (:foreground ,magenta))))
   `(rainbow-delimiters-depth-8-face    ((t (:foreground ,teal))))
   `(rainbow-delimiters-depth-9-face    ((t (:foreground ,cyan))))

   ;; Avy
   `(avy-background-face ((t (:foreground ,base5))))
   `(avy-lead-face       ((t (:background ,red :foreground ,bg :distant-foreground ,fg :weight bold))))
   `(avy-lead-face-0     ((t (:inherit avy-lead-face :background ,blue))))
   `(avy-lead-face-1     ((t (:inherit avy-lead-face :background ,green))))
   `(avy-lead-face-2     ((t (:inherit avy-lead-face :background ,magenta))))

   ;; Ace-window
   `(aw-background-face   ((t (:foreground ,base5))))
   `(aw-leading-char-face ((t (:foreground ,red :weight bold))))

   ;; Pulse
   `(pulse-highlight-face       ((t (:background ,(fsdx-themes--blend-hex blue bg 0.3)))))
   `(pulse-highlight-start-face ((t (:background ,(fsdx-themes--blend-hex blue bg 0.3)))))

   ;; Goggles
   `(goggles-added   ((t (:background ,(fsdx-themes--blend-hex vc-add-color bg 0.3)))))
   `(goggles-changed ((t (:background ,(fsdx-themes--blend-hex vc-change-color bg 0.3)))))
   `(goggles-removed ((t (:background ,(fsdx-themes--blend-hex vc-delete-color bg 0.3)))))

   ;; Complie
   `(compilation-error          ((t (:inherit error :weight bold))))
   `(compilation-info           ((t (:inherit success :weight bold))))
   `(compilation-line-number    ((t (:foreground ,number-color))))
   `(compilation-mode-line-exit ((t (:inherit compilation-info))))
   `(compilation-mode-line-fail ((t (:inherit compilation-error))))
   `(compilation-mode-line-run  ((t (:inherit compilation-warning))))
   `(compilation-warning        ((t (:inherit warning :weight bold))))

   ;; Grep
   ;;;; Grep-mode
   `(grep-heading ((t (:foreground ,green :weight bold))))

   ;;;; Wgrep
   `(wgrep-delete-face ((t (:foreground ,red :strike-through t))))
   `(wgrep-done-face   ((t (:inherit success :weight bold))))
   `(wgrep-face        ((t (:underline ,blue))))
   `(wgrep-file-face   ((t (:inherit wgerp-face))))
   `(wgrep-reject-face ((t (:inherit error :weight bold))))

   ;; Text
   ;;;; Outline
   `(outline-1  ((t (:foreground ,blue :weight bold :extend t))))
   `(outline-2  ((t (:inherit outline-1 :foreground ,green))))
   `(outline-3  ((t (:inherit outline-1 :foreground ,violet))))
   `(outline-4  ((t (:inherit outline-1 :foreground ,cyan))))
   `(outline-5  ((t (:inherit outline-1 :foreground ,yellow))))
   `(outline-6  ((t (:inherit outline-1 :foreground ,red))))
   `(outline-7  ((t (:inherit outline-1 :foreground ,magenta))))
   `(outline-8  ((t (:inherit outline-1 :foreground ,orange))))

   ;;;; Markdown
   `(markdown-code-face               ((t (:background ,(fsdx-themes--lighten base3 0.05) :extend t))))
   `(markdown-footnote-marker-face    ((t (:inherit markdown-link-face))))
   `(markdown-gfm-checkbox-face       ((t (:foreground ,green))))
   `(markdown-header-face             ((t (:foreground ,fg))))
   `(markdown-header-face-1           ((t (:inherit outline-1))))
   `(markdown-header-face-2           ((t (:inherit outline-2))))
   `(markdown-header-face-3           ((t (:inherit outline-3))))
   `(markdown-header-face-4           ((t (:inherit outline-4))))
   `(markdown-header-face-5           ((t (:inherit outline-5))))
   `(markdown-header-face-6           ((t (:inherit outline-6))))
   `(markdown-html-attr-name-face     ((t (:inherit font-lock-variable-name-face))))
   `(markdown-html-attr-value-face    ((t (:inherit font-lock-string-face))))
   `(markdown-html-entity-face        ((t (:inherit font-lock-variable-name-face))))
   `(markdown-html-tag-delimiter-face ((t (:inherit markdown-markup-face))))
   `(markdown-html-tag-name-face      ((t (:inherit font-lock-keyword-face))))
   `(markdown-link-title-face         ((t (:inherit default))))
   `(markdown-markup-face             ((t (:foreground ,fg-alt))))
   `(markdown-metadata-key-face       ((t (:foreground ,blue))))
   `(markdown-metadata-value-face     ((t (:foreground ,green))))
   `(markdown-reference-face          ((t (:inherit markdown-link-face))))

   ;;;; Markdown-ts (builtin in Emacs 31.1)
   `(markdown-ts-code-block     ((t (:background ,(fsdx-themes--lighten base3 0.05) :extend t))))
   `(markdown-ts-delimiter      ((t (:foreground ,fg-alt :weight normal))))
   `(markdown-ts-heading-1      ((t (:inherit outline-1))))
   `(markdown-ts-heading-2      ((t (:inherit outline-2))))
   `(markdown-ts-heading-3      ((t (:inherit outline-3))))
   `(markdown-ts-heading-4      ((t (:inherit outline-4))))
   `(markdown-ts-heading-5      ((t (:inherit outline-5))))
   `(markdown-ts-heading-6      ((t (:inherit outline-6))))
   `(markdown-ts-list-marker    ((t (:foreground ,fg-alt))))
   `(markdown-ts-task-checked   ((t (:foreground ,green))))
   `(markdown-ts-task-unchecked ((t (:inherit markdown-ts-task-checked))))

   ;;;; Latex
   `(TeX-error-description-error          ((t (:inherit error :weight bold))))
   `(TeX-error-description-tex-said       ((t (:inherit success :weight bold))))
   `(TeX-error-description-warning        ((t (:inherit warning :weight bold))))
   `(TeX-fold-folded-face                 ((t (:foreground ,blue))))
   `(TeX-fold-unfolded-face               ((t (:background ,(fsdx-themes--lighten base3 0.05)))))
   `(font-latex-bold-face                 ((t (:inherit bold))))
   `(font-latex-doctex-documentation-face ((t (:background ,bg-alt))))
   `(font-latex-doctex-preprocessor-face  ((t (:inherit (font-lock-preprocessor-face font-latex-doctex-documentation-face) ))))
   `(font-latex-italic-face               ((t (:inherit italic))))
   `(font-latex-math-face                 ((t (:inherit tex-math))))
   `(font-latex-script-char-face          ((t (:foreground ,context-color))))
   `(font-latex-sectioning-0-face         ((t (:inherit outline-1))))
   `(font-latex-sectioning-1-face         ((t (:inherit outline-2))))
   `(font-latex-sectioning-2-face         ((t (:inherit outline-3))))
   `(font-latex-sectioning-3-face         ((t (:inherit outline-4))))
   `(font-latex-sectioning-4-face         ((t (:inherit outline-5))))
   `(font-latex-sectioning-5-face         ((t (:inherit outline-6))))
   `(font-latex-sedate-face               ((t (:foreground ,context-color))))
   `(font-latex-slide-title-face          ((t (:foreground ,fg :weight bold))))
   `(font-latex-string-face               ((t (:inherit font-lock-string-face))))
   `(font-latex-subscript-face            ((t (:inherit font-latex-script-char-face))))
   `(font-latex-underline-face            ((t (:inherit underline))))
   `(font-latex-verbatim-face             ((t (:inherit tex-verbatim))))
   `(font-latex-warning-face              ((t (:inherit font-lock-warning-face))))

   ;;;; Org
   `(org-block                    ((t (:background ,(fsdx-themes--lighten base3 0.05)))))
   `(org-block-begin-line         ((t (:inherit org-block :foreground ,context-color))))
   `(org-block-end-line           ((t (:inherit org-block-begin-line))))
   `(org-checkbox                 ((t (:foreground ,green))))
   `(org-checkbox-statistics-done ((t (:inherit org-done))))
   `(org-checkbox-statistics-todo ((t (:inherit org-todo))))
   `(org-cite                     ((t (:foreground ,(fsdx-themes--blend-hex yellow fg 0.9)))))
   `(org-cite-key                 ((t (:foreground ,(fsdx-themes--blend-hex yellow fg 0.6) :underline t))))
   `(org-code                     ((t (:inherit (org-block font-lock-constant-face)))))
   `(org-date                     ((t (:foreground ,cyan))))
   `(org-document-info            ((t (:foreground ,green))))
   `(org-document-info-keyword    ((t (:foreground ,blue))))
   `(org-document-title           ((t (:inherit org-document-info :weight bold))))
   `(org-done                     ((t (:inherit org-headline-done :weight bold))))
   `(org-drawer                   ((t (:foreground ,context-color))))
   `(org-ellipsis                 ((t (:inherit shadow :underline nil))))
   `(org-footnote                 ((t (:inherit org-link))))
   `(org-formula                  ((t (:inherit org-table))))
   `(org-headline-done            ((t (:inherit shadow))))
   `(org-latex-and-related        ((t (:inherit font-lock-string-face))))
   `(org-link                     ((t (:inherit link :foreground ,blue))))
   `(org-macro                    ((t (:foreground ,magenta))))
   `(org-meta-line                ((t (:foreground ,context-color))))
   `(org-priority                 ((t (:foreground ,context-color))))
   `(org-property-value           ((t (:foreground ,context-color))))
   `(org-quote                    ((t (:inherit org-block :slant italic))))
   `(org-special-keyword          ((t (:foreground ,context-color))))
   `(org-table                    ((t (:inherit org-code))))
   `(org-tag                      ((t (:foreground ,comment-color :weight normal))))
   `(org-todo                     ((t (:foreground ,green :weight bold))))
   `(org-verbatim                 ((t (:foreground ,green :weight normal))))
   `(org-warning                  ((t (:inherit warning))))

   ;;;; Org Agenda
   `(org-agenda-clocking           ((t (:background ,(fsdx-themes--blend-hex blue bg 0.2)))))
   `(org-agenda-date               ((t (:inherit org-agenda-structure))))
   `(org-agenda-date-today         ((t (:inherit org-agenda-date :weight ultra-bold))))
   `(org-agenda-date-weekend       ((t (:inherit org-agenda-date))))
   `(org-agenda-dimmed-todo-face   ((t (:inherit shadown))))
   `(org-agenda-done               ((t (:inherit org-done))))
   `(org-agenda-structure          ((t (:foreground ,green))))
   `(org-scheduled                 ((t (:foreground ,fg))))
   `(org-scheduled-previously      ((t (:inherit org-scheduled))))
   `(org-scheduled-today           ((t (:inherit org-scheduled))))
   `(org-sexp-date                 ((t (:foreground ,fg))))
   `(org-time-grid                 ((t (:inherit shadow))))
   `(org-upcoming-deadline         ((t (:foreground ,(fsdx-themes--blend-hex fg bg 0.8)))))
   `(org-upcoming-distant-deadline ((t (:foreground ,(fsdx-themes--blend-hex fg bg 0.5)))))

   ;; Prog
   ;;;; Eglot
   `(eglot-diagnostic-tag-unnecessary ((t (:inherit shadow :underline (:style wave :color ,base5)))))
   `(eglot-inlay-hint-face            ((t (:background ,bg-alt :foreground ,base5))))

   ;;;; Lsp-Bridge
   `(acm-frame-border-face                          ((t (:background ,border-color))))
   `(acm-frame-default-face                         ((t (:inherit tooltip))))
   `(acm-frame-select-face                          ((t (:background ,bg :foreground ,fg))))
   `(lsp-bridge-dart-closing-label-face             ((t (:inherit shadow))))
   `(lsp-bridge-diagnostics-error-face              ((t (:underline (:style wave :color ,red)))))
   `(lsp-bridge-diagnostics-hint-face               ((t (:underline (:style wave :color ,base5)))))
   `(lsp-bridge-diagnostics-info-face               ((t (:underline (:style wave :color ,green)))))
   `(lsp-bridge-diagnostics-warning-face            ((t (:underline (:style wave :color ,yellow)))))
   `(lsp-bridge-document-highlight-face             ((t (:inherit highlight))))
   `(lsp-bridge-inlay-hint-face                     ((t (:background ,bg-alt :foreground ,base5))))
   `(lsp-bridge-peek--highlight-symbol-face         ((t (:background ,(fsdx-themes--darken blue 0.2) :foreground ,fg :weight bold :box t))))
   `(lsp-bridge-peek-ace-str-face                   ((t (:background ,red :foreground ,bg :distant-foreground ,fg :weight bold))))
   `(lsp-bridge-peek-border-face                    ((t (:background ,border-color :height 15 :extend t))))
   `(lsp-bridge-ref-font-lock-column-number         ((t (:inherit compilation-column-number))))
   `(lsp-bridge-ref-font-lock-command               ((t (:inherit shadow))))
   `(lsp-bridge-ref-font-lock-diagnostic            ((t (:inherit warning :weight bold))))
   `(lsp-bridge-ref-font-lock-file                  ((t (:foreground ,green :weight bold))))
   `(lsp-bridge-ref-font-lock-function-location     ((t (:inherit match))))
   `(lsp-bridge-ref-font-lock-header-line-edit-mode ((t (:foreground ,yellow :weight bold))))
   `(lsp-bridge-ref-font-lock-header-line-text      ((t (:foreground ,fg :weight bold))))
   `(lsp-bridge-ref-font-lock-line-number           ((t (:inherit compilation-line-number))))
   `(lsp-bridge-ref-font-lock-mark-changed          ((t (:inherit success :weight bold))))
   `(lsp-bridge-ref-font-lock-mark-deleted          ((t (:foreground ,red :strike-through t))))
   `(lsp-bridge-ref-font-lock-match                 ((t (:inherit match))))
   `(lsp-bridge-ref-font-lock-position-splitter     ((t (:inherit shadow))))

   ;; Makefile-mode
   `(makefile-targets     ((t (:inherit font-lock-keyword-face))))
   `(makefile-space       ((t (:background ,red))))
   `(makefile-makepp-perl ((t (:foreground ,violet))))

   ;; Sh-Script
   `(sh-quoted-exec ((t (:inherit font-lock-constant-face))))
   `(sh-heredoc     ((t (:inherit font-lock-string-face :weight bold))))

   ;; Yasnippet
   `(yas-field-highlight-face ((t (:inherit match))))

   ;; Tempel
   `(tempel-default ((t (:background ,(fsdx-themes--blend-hex blue bg 0.1) :foreground ,(fsdx-themes--blend-hex blue fg 0.6) :weight bold))))
   `(tempel-field   ((t (:background ,(fsdx-themes--blend-hex magenta bg 0.1) :foreground ,(fsdx-themes--blend-hex magenta fg 0.6) :weight bold))))
   `(tempel-form    ((t (:background ,(fsdx-themes--blend-hex green bg 0.1) :foreground ,(fsdx-themes--blend-hex green fg 0.6) :weight bold))))

   ;; Elfeed
   `(elfeed-log-debug-level-face     ((t (:foreground ,context-color))))
   `(elfeed-log-error-level-face     ((t (:inherit error))))
   `(elfeed-log-info-level-face      ((t (:inherit success))))
   `(elfeed-log-warn-level-face      ((t (:inherit warning))))
   `(elfeed-search-date-face         ((t (:foreground ,green))))
   `(elfeed-search-feed-face         ((t (:foreground ,blue))))
   `(elfeed-search-filter-face       ((t (:foreground ,magenta))))
   `(elfeed-search-tag-face          ((t (:foreground ,comment-color))))
   `(elfeed-search-title-face        ((t (:foreground ,context-color))))
   `(elfeed-search-unread-count-face ((t (:foreground ,yellow))))
   `(elfeed-search-unread-title-face ((t (:foreground ,fg))))

   ;; Visual Replace
   `(visual-replace-delete-match ((t (:background ,bg-alt :foreground ,red :strike-through t))))

   ;; Gt
   `(gt-buffer-render-block-prefix-face  ((t (:foreground ,green))))
   `(gt-buffer-render-error-face         ((t (:inherit error))))
   `(gt-buffer-render-inline-prefix-face ((t (:forecolor ,green))))
   `(gt-buffer-render-source-face        ((t (:foreground ,green))))
   `(gt-logger-buffer-timestamp-face     ((t (:inherit shadow))))
   `(gt-overlay-prefix-face              ((t (:inherit shadow))))
   `(gt-overlay-source-face              ((t (:underline (:style wave :color ,context-color)))))
   `(gt-render-prefix-face               ((t (:inherit shadow))))
   `(gt-stardict-dict-face               ((t (:foreground ,context-color))))
   `(gt-stardict-phonetic-face           ((t (:inherit font-lock-string-face))))
   `(gt-stardict-word-face               ((t (:weight bold))))
   `(gt-youdao-dict-label-face           ((t (:foreground ,magenta))))
   `(gt-youdao-dict-phonetic-face        ((t (:inherit font-lock-string-face))))
   `(gt-youdao-suggest-cixing-face       ((t (:inherit font-lock-warning-face))))

   ;; END
   )

  (custom-theme-set-variables
   'fsdx-solarized-light
   ;; Gt Posframe
   `(gt-pin-posframe-bdcolor   ,border-color)
   `(gt-pop-posframe-backcolor (face-background 'tooltip nil t))
   `(gt-pop-posframe-forecolor (face-foreground 'tooltip nil t))

   ;; End
   ))

(provide-theme 'fsdx-solarized-light)
;;; fsdx-solarized-light-theme.el ends here
