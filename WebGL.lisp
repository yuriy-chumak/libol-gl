(define setup:autorender-mode #true)

(define (native:create-context title)
   (print-to stderr "OpenGL version: " (glGetString GL_VERSION))
   (print-to stderr "OpenGL vendor: " (glGetString GL_VENDOR))
   (print-to stderr "OpenGL renderer: " (glGetString GL_RENDERER))
   ['webGL])

(define (native:enable-context context) #true)
(define (native:disable-context context) #false)
(define (native:swap-buffers context) #f) ;(glFinish))


(define (native:process-events context handler)
   (syscall 24 0) ; yield
   #false)

(define (os:SetWindowTitle context title)
   (print "os:SetWindowTitle")
   ;; TBD.
   #false)
(define (os:SetWindowSize context width height) #false)
(define (os:HideCursor context) #false)
(define (os:GetMousePos context) #false)
