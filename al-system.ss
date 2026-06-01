(load-shared-object "liballegro.so")
(load-shared-object "libscheme_allegro5_bridge.so")

(library (al system)
  (export init)
  (import (al internal)
          (chezscheme))

  (define-extern-procedure albr_init () boolean)

  (define (init)
    (albr_init)))


