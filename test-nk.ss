(load "al.ss")

(load "nk.ss")
(import (prefix (nk) nk:))

(al:init)

(al:init-primitives-addon)

(al:install-keyboard)
(al:install-mouse)

(define disp (al:create-display 800 600))

(define queue (al:create-event-queue))
(al:register-event-source queue (al:get-keyboard-event-source))
(al:register-event-source queue (al:get-mouse-event-source))
(al:register-event-source queue (al:get-display-event-source disp))

(define font 
  (alnk:font-create-from-file 
    "/usr/share/fonts/truetype/terminus/TerminusTTF-4.46.0.ttf" 14 0))

(define nk (alnk:init font disp 800 600))

(let loop ([exit #f])
  (when (not exit)
    (nk:input-begin nk)
    (let evt-proc-loop ()
      (let ([evt (al:get-next-event queue)])
        (when evt
          (when (and (eq? (car evt) 'event-key-down)
                     (eq? (cadr (memq 'keycode: evt)) 'key-q))
            (set! exit #t))
          ; ... other events
          (printf "Got event, repr: ~a\n" evt)
          (alnk:handle-event evt)
          (evt-proc-loop))))
    (nk:input-end nk)

    (when (nk:begin nk "Title" 100 100 640 480 #x5f)
      #t)
    (nk:end nk)

    (al:clear-to-color (al:map-rgba 33 33 33 0))
    (al:draw-line 0 0 800 600 (al:map-rgba 0 100 0 0) 3.0)
    (al:draw-line 800 0 0.0 600 (al:map-rgba 0 0 100 0) 1.5)
    (al:draw-filled-circle 400 300 150.5 (al:map-rgba 160 160 30 100))
    (alnk:render)

    (al:flip-display)

    (loop exit)))

(alnk:shutdown)
