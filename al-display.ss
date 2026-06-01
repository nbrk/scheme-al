(library (al display)
  (export create-display
          get-display-event-source
          flip-display)
  (import (al internal)
          (chezscheme))

  (define-extern-procedure al_create_display (int int) uptr)
  (define-extern-procedure al_destroy_display (uptr) void)
  (define-extern-procedure al_get_display_event_source (uptr) uptr)
  (define-extern-procedure al_flip_display () void)

  (define (create-display w h)
    (make-al-guarded-object 'display (al_create_display w h) al_destroy_display))

  (define (get-display-event-source d)
    (al_get_display_event_source (car d)))

  (define (flip-display)
    (al_flip_display)))


