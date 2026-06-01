(library (al drawing)
  (export clear-to-color
          draw-pixel)
  (import (al internal)
          (al color)
          (chezscheme))

  (define-extern-procedure albr_clear_to_color ((*  ALLEGRO_COLOR)) void)
  (define-extern-procedure albr_draw_pixel (float float (*  ALLEGRO_COLOR)) void)

  ;; Heap pre-allocated shared buffer for passing arguments, local to this module
  (define +color-arg-0+
    (make-ftype-pointer ALLEGRO_COLOR (foreign-alloc (ftype-sizeof ALLEGRO_COLOR))))

  (define (clear-to-color colrep)
    (repr->color! colrep +color-arg-0+)
    (albr_clear_to_color +color-arg-0+))

  (define (draw-pixel x y colrep)
    (repr->color! colrep +color-arg-0+)
    (albr_draw_pixel (inexact x) (inexact y) +color-arg-0+)))

