;; == BASE CONFIG ==
;; Lexical binding warning ignore for emacs >=31.0.90
(setq warning-inhibit-types '((files missing-lexbind-cookie)))

;; performance
(setq gc-cons-threshold 10000000) ;; 10MB
(setq read-process-output-max (* 1024 1024 4))
(setq native-comp-jit-compilation t)

;; customize
(setq custom-file (locate-user-emacs-file "customize.el"))
(load custom-file 'noerror 'nomessage)

;; MELPA
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

;; == GUI ==
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(setq ring-bell-function 'ignore)

;; resize font size doesnt resize window
(setq frame-inhibit-implied-resize '(font))

;; == EMACS ==
;; "#file#" && "file~" (save and backup) disabled
(setq make-backup-files nil)
(setq auto-save-default nil)

(setq inhibit-startup-screen t)
(setq inhibit-startup-echo-area-message "neo")

;; clipboard
(setq select-enable-clipboard t)
(setq select-enable-primary t)
(setq save-interprogram-paste-before-kill t)

;; Dired
(setq dired-listing-switches "-alh --group-directories-first")
(setq dired-dwim-target t)
(setq dired-kill-when-opening-new-dired-buffer t)
(setq dired-auto-revert-buffer t)

;; == COMPLETION ==
(setq completion-styles '(basic substring flex))
(fido-vertical-mode 1)
;; ghost text
(global-completion-preview-mode 1)

;; == DISABLE GUARDRAILS ==
(put 'upcase-region 'disabled nil)

;; == VARIABLES ==
;; word-wrap
(global-visual-line-mode 1)

;; == REMAPS ==
(global-set-key [remap list-buffers] 'ibuffer)

;; == PACKAGES ==
(use-package gptel
  :ensure t
  :commands (gptel gptel-send gptel-menu gptel-add-file)
  :bind ("C-c g" . gptel-send)
  :config
  (gptel-make-deepseek "Z.ai"
    :host "api.z.ai"
    :endpoint "/api/paas/v4/chat/completions"
    :key #'gptel-api-key-from-auth-source
    :stream t
    :models '(glm-5.3-flash glm-4.6))
  (setq gptel-model 'deepseek-flash
        gptel-backend
        (gptel-make-deepseek "DeepSeek"
          :stream t
          :key #'gptel-api-key-from-auth-source
          :models
          '((deepseek-flash
             :description "DeepSeek-V4.1-Flash"
             :capabilities (media url tool-use reasoning json)
             :mime-types ("image/jpeg" "image/png" "image/gif" "image/webp")
             :context-window 1000
             :input-cost 0.3
             :output-cost 1.2)
            (deepseek-v4-pro
             :description "DeepSeek-V4-Pro-0813"
             :capabilities (tool-use reasoning json)
             :context-window 1000
             :input-cost 1.32
             :output-cost 3.96)))))

(use-package nov
  :ensure t
  :mode ("\\.epub\\'" . nov-mode)
  :config
  (setq nov-text-width t))

(use-package ultra-scroll
  :ensure t
  :init
  (setq scroll-conservatively 101
        scroll-margin 0)
  :config
  (ultra-scroll-mode 1))

;; vterm
(use-package vterm
  :ensure t)

;; file extensions
(use-package markdown-mode
  :ensure t)

;; Themes

(use-package doom-themes
  :ensure t)

;; === PERSONALIZATION ==
(load-theme 'doom-rouge t)
;; faces
(set-face-attribute 'default nil
		    :font "Libertinus Mono-15")
