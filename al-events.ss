(library (al events)
  (export create-event-queue
          register-event-source
          wait-for-event
          get-next-event)
  (import (al internal)
          (al keycodes)
          (chezscheme))

  (define ALLEGRO_EVENT_JOYSTICK_AXIS                 1)
  (define ALLEGRO_EVENT_JOYSTICK_BUTTON_DOWN          2)
  (define ALLEGRO_EVENT_JOYSTICK_BUTTON_UP            3)
  (define ALLEGRO_EVENT_JOYSTICK_CONFIGURATION        4)
  (define ALLEGRO_EVENT_KEY_DOWN                     10)
  (define ALLEGRO_EVENT_KEY_CHAR                     11)
  (define ALLEGRO_EVENT_KEY_UP                       12)
  (define ALLEGRO_EVENT_MOUSE_AXES                   20)
  (define ALLEGRO_EVENT_MOUSE_BUTTON_DOWN            21)
  (define ALLEGRO_EVENT_MOUSE_BUTTON_UP              22)
  (define ALLEGRO_EVENT_MOUSE_ENTER_DISPLAY          23)
  (define ALLEGRO_EVENT_MOUSE_LEAVE_DISPLAY          24)
  (define ALLEGRO_EVENT_MOUSE_WARPED                 25)
  (define ALLEGRO_EVENT_TIMER                        30)
  (define ALLEGRO_EVENT_DISPLAY_EXPOSE               40)
  (define ALLEGRO_EVENT_DISPLAY_RESIZE               41)
  (define ALLEGRO_EVENT_DISPLAY_CLOSE                42)
  (define ALLEGRO_EVENT_DISPLAY_LOST                 43)
  (define ALLEGRO_EVENT_DISPLAY_FOUND                44)
  (define ALLEGRO_EVENT_DISPLAY_SWITCH_IN            45)
  (define ALLEGRO_EVENT_DISPLAY_SWITCH_OUT           46)
  (define ALLEGRO_EVENT_DISPLAY_ORIENTATION          47)
  (define ALLEGRO_EVENT_DISPLAY_HALT_DRAWING         48)
  (define ALLEGRO_EVENT_DISPLAY_RESUME_DRAWING       49)
  (define ALLEGRO_EVENT_TOUCH_BEGIN                  50)
  (define ALLEGRO_EVENT_TOUCH_END                    51)
  (define ALLEGRO_EVENT_TOUCH_MOVE                   52)
  (define ALLEGRO_EVENT_TOUCH_CANCEL                 53)
  (define ALLEGRO_EVENT_DISPLAY_CONNECTED            60)
  (define ALLEGRO_EVENT_DISPLAY_DISCONNECTED         61)
  (define ALLEGRO_EVENT_DROP                         62)

  (define-ftype ALLEGRO_DISPLAY_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [x int]
                  [y int]
                  [width int]
                  [height int]
                  [orientation int]))
  (define-ftype ALLEGRO_JOYSTICK_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [id uptr]
                  [stick int]
                  [axis int]
                  [pos float]
                  [button int]))
  (define-ftype ALLEGRO_KEYBOARD_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [display uptr]
                  [keycode int]
                  [unichar int]
                  [modifiers unsigned-int]
                  [repeat boolean]))
  (define-ftype ALLEGRO_MOUSE_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [display uptr]
                  [x int]
                  [y int]
                  [z int]
                  [w int]
                  [dx int]
                  [dy int]
                  [dz int]
                  [dw int]
                  [button unsigned-int]
                  [pressure float]))
  (define-ftype ALLEGRO_TIMER_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [count integer-64]
                  [error double]))
  (define-ftype ALLEGRO_TOUCH_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [display uptr]
                  [id int]
                  [x float]
                  [y float]
                  [dx float]
                  [dy float]
                  [primary boolean]))
  (define-ftype ALLEGRO_USER_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [_ uptr]
                  [data1 iptr]
                  [data2 iptr]
                  [data3 iptr]
                  [data4 iptr]))
  (define-ftype ALLEGRO_DROP_EVENT
                (struct
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [x int]
                  [y int]
                  [row int]
                  [is_file boolean]
                  [text uptr]
                  [is_complete boolean]))


  ;; Allegro general event. We ditch union and treat this like an opaque memory
  ;; block enough to hold all events data, overlaying with structures above.
  (define-ftype ALLEGRO_EVENT
                (struct  
                  [type unsigned-int]
                  [source uptr]
                  [timestamp double]
                  [data (array 108 char)])) ;; NOTE: enough to hold any payload: 128-24

  ;; Heap pre-allocated shared buffer for passing arguments
  (define +event-arg-0+
    (make-ftype-pointer ALLEGRO_EVENT (foreign-alloc (ftype-sizeof ALLEGRO_EVENT))))

  (define-extern-procedure al_create_event_queue () uptr)
  (define-extern-procedure al_destroy_event_queue (uptr) void)
  (define-extern-procedure al_register_event_source (uptr uptr) void)
  (define-extern-procedure al_wait_for_event (uptr (* ALLEGRO_EVENT)) void)
  (define-extern-procedure al_get_next_event (uptr (* ALLEGRO_EVENT)) boolean)

  ;; Our representations of Allegro events (dispatched by type tag))
  (define (event->repr* evt)

    ;; We use these tags instead of numeric event types 
    (define (event->type-repr evt)
      (let ((type (ftype-ref ALLEGRO_EVENT (type) evt)))
        (cond
          ((= type ALLEGRO_EVENT_JOYSTICK_BUTTON_DOWN  ) 'event-joystick-button-down ) 
          ((= type ALLEGRO_EVENT_JOYSTICK_BUTTON_UP    ) 'event-joystick-button-up   ) 
          ((= type ALLEGRO_EVENT_JOYSTICK_CONFIGURATION) 'event-joystick-configuration)
          ((= type ALLEGRO_EVENT_KEY_DOWN              ) 'event-key-down             ) 
          ((= type ALLEGRO_EVENT_KEY_CHAR              ) 'event-key-char             ) 
          ((= type ALLEGRO_EVENT_KEY_UP                ) 'event-key-up               ) 
          ((= type ALLEGRO_EVENT_MOUSE_AXES            ) 'event-mouse-axes           ) 
          ((= type ALLEGRO_EVENT_MOUSE_BUTTON_DOWN     ) 'event-mouse-button-down    ) 
          ((= type ALLEGRO_EVENT_MOUSE_BUTTON_UP       ) 'event-mouse-button-up      ) 
          ((= type ALLEGRO_EVENT_MOUSE_ENTER_DISPLAY   ) 'event-mouse-enter-display  ) 
          ((= type ALLEGRO_EVENT_MOUSE_LEAVE_DISPLAY   ) 'event-mouse-leave-display  ) 
          ((= type ALLEGRO_EVENT_MOUSE_WARPED          ) 'event-mouse-warped         ) 
          ((= type ALLEGRO_EVENT_TIMER                 ) 'event-timer                ) 
          ((= type ALLEGRO_EVENT_DISPLAY_EXPOSE        ) 'event-display-expose       ) 
          ((= type ALLEGRO_EVENT_DISPLAY_RESIZE        ) 'event-display-resize       ) 
          ((= type ALLEGRO_EVENT_DISPLAY_CLOSE         ) 'event-display-close        ) 
          ((= type ALLEGRO_EVENT_DISPLAY_LOST          ) 'event-display-lost         ) 
          ((= type ALLEGRO_EVENT_DISPLAY_FOUND         ) 'event-display-found        ) 
          ((= type ALLEGRO_EVENT_DISPLAY_SWITCH_IN     ) 'event-display-switch-in    ) 
          ((= type ALLEGRO_EVENT_DISPLAY_SWITCH_OUT    ) 'event-display-switch-out   ) 
          ((= type ALLEGRO_EVENT_DISPLAY_ORIENTATION   ) 'event-display-orientation  ) 
          ((= type ALLEGRO_EVENT_DISPLAY_HALT_DRAWING  ) 'event-display-halt-drawing ) 
          ((= type ALLEGRO_EVENT_DISPLAY_RESUME_DRAWING) 'event-display-resume-drawing)
          ((= type ALLEGRO_EVENT_TOUCH_BEGIN           ) 'event-touch-begin          ) 
          ((= type ALLEGRO_EVENT_TOUCH_END             ) 'event-touch-end            ) 
          ((= type ALLEGRO_EVENT_TOUCH_MOVE            ) 'event-touch-move           ) 
          ((= type ALLEGRO_EVENT_TOUCH_CANCEL          ) 'event-touch-cancel         ) 
          ((= type ALLEGRO_EVENT_DISPLAY_CONNECTED     ) 'event-display-connected    ) 
          ((= type ALLEGRO_EVENT_DISPLAY_DISCONNECTED  ) 'event-display-disconnected ) 
          ((= type ALLEGRO_EVENT_DROP                  ) 'event-drop                 ) 
          (else (error 'event->type-repr "Invalid Allegro event type" type)))))

    ;; Concrete representations
    (define (event->keyboard-event-repr typerepr evt)
      (let ([e (make-ftype-pointer ALLEGRO_KEYBOARD_EVENT (ftype-pointer-address evt))])
        `(,typerepr
           source: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (source) e)
           timestamp: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (timestamp) e)
           display: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (display) e)
           keycode: ,(keycode->symbol (ftype-ref ALLEGRO_KEYBOARD_EVENT (keycode) e))
           unichar: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (unichar) e)
           moifiers: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (modifiers) e)
           repeat: ,(ftype-ref ALLEGRO_KEYBOARD_EVENT (repeat) e))))
    (define (event->display-event-repr typerepr evt)
      (let ([e (make-ftype-pointer ALLEGRO_DISPLAY_EVENT (ftype-pointer-address evt))])
        `(,typerepr
           source: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (source) e)
           timestamp: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (timestamp) e)
           x: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (x) e)
           y: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (y) e)
           width: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (width) e)
           height: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (height) e)
           orientation: ,(ftype-ref ALLEGRO_DISPLAY_EVENT (orientation) e))))
    (define (event->mouse-event-repr typerepr evt)
      (let ([e (make-ftype-pointer ALLEGRO_MOUSE_EVENT (ftype-pointer-address evt))])
        `(,typerepr
           source: ,(ftype-ref ALLEGRO_MOUSE_EVENT (source) e)
           timestamp: ,(ftype-ref ALLEGRO_MOUSE_EVENT (timestamp) e)
           display: ,(ftype-ref ALLEGRO_MOUSE_EVENT (display) e)
           x: ,(ftype-ref ALLEGRO_MOUSE_EVENT (x) e)
           y: ,(ftype-ref ALLEGRO_MOUSE_EVENT (y) e)
           z: ,(ftype-ref ALLEGRO_MOUSE_EVENT (z) e)
           w: ,(ftype-ref ALLEGRO_MOUSE_EVENT (w) e)
           dx: ,(ftype-ref ALLEGRO_MOUSE_EVENT (dx) e)
           dy: ,(ftype-ref ALLEGRO_MOUSE_EVENT (dy) e)
           dz: ,(ftype-ref ALLEGRO_MOUSE_EVENT (dz) e)
           dw: ,(ftype-ref ALLEGRO_MOUSE_EVENT (dw) e)
           button: ,(ftype-ref ALLEGRO_MOUSE_EVENT (button) e)
           pressure: ,(ftype-ref ALLEGRO_MOUSE_EVENT (pressure) e))))
    (define (event->timer-event-repr typerepr evt)
      (let ([e (make-ftype-pointer ALLEGRO_TIMER_EVENT (ftype-pointer-address evt))])
        `(,typerepr
           source: ,(ftype-ref ALLEGRO_TIMER_EVENT (source) e)
           timestamp: ,(ftype-ref ALLEGRO_TIMER_EVENT (timestamp) e)
           count: ,(ftype-ref ALLEGRO_TIMER_EVENT (count) e)
           error: ,(ftype-ref ALLEGRO_TIMER_EVENT (error) e))))
    ; TODO: other representations


    ;; Maps event types to their concrete representations
    (let ((typerepr (event->type-repr evt)))
      (case typerepr
        ((event-key-down 
           event-key-up 
           event-key-char)
         (event->keyboard-event-repr typerepr evt))

        ((event-display-expose        
           event-display-resize        
           event-display-close         
           event-display-lost          
           event-display-found         
           event-display-switch-in     
           event-display-switch-out    
           event-display-orientation   
           event-display-halt-drawing  
           event-display-resume-drawing
           event-display-connected
           event-display-disconnected)
         (event->display-event-repr typerepr evt))

        (( event-mouse-axes            
           event-mouse-button-down     
           event-mouse-button-up       
           event-mouse-enter-display   
           event-mouse-leave-display   
           event-mouse-warped )
         (event->mouse-event-repr typerepr evt))

        ((event-timer)
         (event->timer-event-repr typerepr evt))

        ; TODO: dispatch creation of other reprs

        (else (error 'event->repr "No representation yet for Allegro event type" typerepr)))))

  ;; Add (raw) allegro event ptr to each event repr
  (define (event->repr evt)
    (let ([repr (event->repr* evt)])
      (append repr (list 'fptr: (ftype-pointer-address evt)))))

  (define (create-event-queue)
    (make-al-guarded-object 'event-queue (al_create_event_queue) al_destroy_event_queue))

  (define (register-event-source q source)
    (al_register_event_source (car q) source))

  (define (wait-for-event q)
    (al_wait_for_event (car q) +event-arg-0+)
    (event->repr +event-arg-0+))

  ;; returns representation of the next event in q, or #f
  (define (get-next-event q)
    (if (al_get_next_event (car q) +event-arg-0+)
      (event->repr +event-arg-0+)
      #f)))

