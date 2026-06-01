(load "al.ss")

(al:init)
(al:install-keyboard)
(al:install-mouse)

(define disp (al:create-display 800 600))

(define queue (al:create-event-queue))
(al:register-event-source queue (al:get-keyboard-event-source))
(al:register-event-source queue (al:get-mouse-event-source))
(al:register-event-source queue (al:get-display-event-source disp))

(define (wait-print)
  (let ((evt (al:wait-for-event queue)))
    (printf "Got event: ~a\n" evt)))

; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)
; (wait-print)


(let loop ([running #t])
  (when running

    (al:clear-to-color (al:map-rgba 33 33 33 0))

    (let evtproc-loop ([evt (al:get-next-event queue)])
      (when evt
        (printf "Event repr: ~a\n" evt)

        (when (eq? (car evt) 'event-mouse-axes)
          (let ([x (cadr (memq 'x: evt))]
                [y (cadr (memq 'y: evt))])
            (when (> (cadr (memq 'pressure: evt)) 0)
              (al:draw-pixel x y (al:map-rgba 0 255 0 0)))))
        (when (eq? (car evt) 'event-display-close)
          (printf "Byebye\n")
          (set! running #f))

        (evtproc-loop (al:get-next-event queue))))


    (al:flip-display)

    (loop running)))

;(exit)
