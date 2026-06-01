(library (al mouse)
  (export install-mouse
          get-mouse-event-source)
  (import (al internal)
          (chezscheme))

  (define-extern-procedure al_install_mouse () void)
  (define-extern-procedure al_get_mouse_event_source () uptr)

  (define (install-mouse)
    (al_install_mouse))

  (define (get-mouse-event-source)
    (al_get_mouse_event_source)))


