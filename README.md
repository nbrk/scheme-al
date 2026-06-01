# scheme-al

## Description
Thin Scheme bindings to Allegro 5 game programming library and Nuklear
immediate-mode UI. Developed to be used with Chez Scheme but may apply to other
R6RS schemes as well.

**Work in progress**, only a tiny fraction of the C API is bound, but the overall
foundation (dealing with pass-by-value structs, finalizers etc.) is laid down.

## Example
Only a small fraction of Allegro 5 API is bound. Just enough to experiment with
some basic demos of event handling and drawing:

``` scheme
(load "al.ss")

(al:init)
(al:init-primitives-addon)
(al:install-keyboard)
(al:install-mouse)

(define disp (al:create-display 800 600))
(define queue (al:create-event-queue))
(al:register-event-source queue (al:get-keyboard-event-source))
(al:register-event-source queue (al:get-mouse-event-source))
(al:register-event-source queue (al:get-display-event-source disp))

(let loop ([exit #f]
           [x -1]
           [y -1])
  (when (not exit)
    (al:clear-to-color (al:map-rgba 33 33 33 0))
    (al:draw-line 0 0 800 600 (al:map-rgba 0 100 0 0) 3.0)
    (al:draw-line 800 0 0.0 600 (al:map-rgba 0 0 100 0) 1.5)
    (al:draw-filled-circle 400 300 150.5 (al:map-rgba 160 160 30 100))
    (when (and (positive? x) (positive? y))
      (al:draw-filled-circle x y 50.0 (al:map-rgba-f 0.3 0.3 0.3 0.8))
      (al:draw-line 0 0 x y (al:map-rgba (random 255) 0 (random 255) 170) 2.0))
    (al:flip-display)

    (let evt-proc-loop ()
      (let ([evt (al:get-next-event queue)])
        (when evt
          (when (eq? (car evt) 'event-mouse-axes)
            (set! x (cadr (memq 'x: evt)))
            (set! y (cadr (memq 'y: evt))))
          (when (and (eq? (car evt) 'event-key-down)
                     (eq? (cadr (memq 'keycode: evt)) 'key-q))
            (set! exit #t))
          ; ... other events
          (evt-proc-loop))))

    (loop exit x y)))
```

## TODO
- bind more basic API from Allegro and Allegro addons
- bind basic Nuklear
- tests
- automatization, bind more API

