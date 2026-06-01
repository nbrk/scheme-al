(library (al keyboard)
  (export install-keyboard
          get-keyboard-event-source)
  (import (al internal)
          (chezscheme))
  (define-extern-procedure al_install_keyboard () boolean)
  (define-extern-procedure al_get_keyboard_event_source () uptr)

  (define (install-keyboard)
    (al_install_keyboard))

  (define (get-keyboard-event-source)
    (al_get_keyboard_event_source))


  )
