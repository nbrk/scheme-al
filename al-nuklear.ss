(load-shared-object "libscheme_allegro5_nk_bridge.so")

(library (al nuklear)
  (export font-create-from-file
          init
          handle-event
          render
          shutdown)
  (import (al internal)
          (chezscheme))

  (define-extern-procedure nk_allegro5_font_create_from_file (string unsigned-int unsigned-int) uptr)
  (define-extern-procedure nk_allegro5_init (uptr uptr unsigned-int unsigned-int) uptr)
  (define-extern-procedure nk_allegro5_handle_event (ptr) int)
  (define-extern-procedure nk_allegro5_render () void)
  (define-extern-procedure nk_allegro5_shutdown () void)
  (define-extern-procedure nk_allegro5_font_del (uptr) void)

  (define (font-create-from-file path size flags)
    (let ([font (nk_allegro5_font_create_from_file path size flags)])
      (if font
        (make-al-guarded-object 'nk-allegro5-font font nk_allegro5_font_del)
        (error 'nk-allegro5-font-create-from-file "Error loading nk font" path))))

  (define (init font disp width height)
    (let ([nk (nk_allegro5_init (car font) (car disp) width height)])
      (if nk
        (make-al-guarded-object 'nk-context nk (lambda (_) (shutdown)))
        (error 'nk-allegro5-init "Error creating nuklear context" nk))))

  (define (handle-event evtrep)
    (let ([fptr (cdr (memq 'fptr: evtrep))])
      (nk_allegro5_handle_event fptr)))

  (define (render)
    (nk_allegro5_render))

  (define (shutdown)
    (nk_allegro5_shutdown))

  )
