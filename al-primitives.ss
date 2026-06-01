(load-shared-object "liballegro_primitives.so")

(library (al primitives)
  (export init-primitives-addon
          draw-line
          draw-triangle
          draw-rectangle
          draw-circle
          draw-filled-triangle
          draw-filled-rectangle
          draw-filled-circle)
  (import (al internal)
          (al color)
          (chezscheme))


  ; (load "al-internal.ss")
  ; (load "al-color.ss")

  ;; Heap pre-allocated shared buffer for passing arguments, local to this module
  (define +color-arg-0+
    (make-ftype-pointer ALLEGRO_COLOR (foreign-alloc (ftype-sizeof ALLEGRO_COLOR))))

  (define-extern-procedure al_init_primitives_addon () boolean)
  (define-extern-procedure albr_draw_line 
                           (float float float float (* ALLEGRO_COLOR) float) void)
  (define-extern-procedure albr_draw_triangle 
                           (float float float float float float (* ALLEGRO_COLOR) float) 
                           void)
  (define-extern-procedure albr_draw_rectangle 
                           (float float float float (* ALLEGRO_COLOR) float)
                           void)
  (define-extern-procedure albr_draw_circle (float float float (* ALLEGRO_COLOR) float) void)
  (define-extern-procedure albr_draw_filled_triangle 
                           (float float float float float float (* ALLEGRO_COLOR)) 
                           void)
  (define-extern-procedure albr_draw_filled_rectangle 
                           (float float float float (* ALLEGRO_COLOR))
                           void)
  (define-extern-procedure albr_draw_filled_circle 
                           (float float float (* ALLEGRO_COLOR)) 
                           void)

  (define (init-primitives-addon)
    (al_init_primitives_addon))

  (define (draw-line x1 y1 x2 y2 colrep thick)
    (repr->color! colrep +color-arg-0+)
    (albr_draw_line (inexact x1) (inexact y1) (inexact x2) (inexact y2) +color-arg-0+ (inexact thick)))

  (define (draw-triangle x1 y1 x2 y2 x3 y3 colrep thick)
    (repr->color! colrep +color-arg-0+)
    (albr_draw_triangle (inexact x1) (inexact y1) (inexact x2) (inexact y2) (inexact x3) (inexact y3) +color-arg-0+ (inexact thick)))

  (define (draw-rectangle x1 y1 x2 y2 colrep thick)
    (repr->color! colrep +color-arg-0+)
    (albr_draw_rectangle (inexact x1) (inexact y1) (inexact x2) (inexact y2) +color-arg-0+ (inexact thick)))

  (define (draw-circle cx cy r colrep thick)
    (repr->color! colrep +color-arg-0+)
    (albr_draw_circle (inexact cx) (inexact cy) (inexact r) +color-arg-0+ (inexact thick)))

  (define (draw-filled-triangle x1 y1 x2 y2 x3 y3 colrep )
    (repr->color! colrep +color-arg-0+)
    (albr_draw_filled_triangle (inexact x1) (inexact y1) (inexact x2) (inexact y2) (inexact x3) (inexact y3) +color-arg-0+ ))

  (define (draw-filled-rectangle x1 y1 x2 y2 colrep )
    (repr->color! colrep +color-arg-0+)
    (albr_draw_filled_rectangle (inexact x1) (inexact y1) (inexact x2) (inexact y2) +color-arg-0+ ))

  (define (draw-filled-circle cx cy r colrep )
    (repr->color! colrep +color-arg-0+)
    (albr_draw_filled_circle (inexact cx) (inexact cy) (inexact r) +color-arg-0+ )))
