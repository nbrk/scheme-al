(library (al color)
  (export ALLEGRO_COLOR
          color->repr
          repr->color!
          map-rgba
          map-rgba-f
          unmap-rgba
          unmap-rgba-f)
  (import (al internal)
          (chezscheme))
  (define-ftype ALLEGRO_COLOR
                (struct
                  [r float]
                  [g float]
                  [b float]
                  [a float]))

  ;; Heap pre-allocated shared buffer for passing arguments
  (define +color-arg-0+
    (make-ftype-pointer ALLEGRO_COLOR (foreign-alloc (ftype-sizeof ALLEGRO_COLOR))))
  (define +color-arg-1+
    (make-ftype-pointer ALLEGRO_COLOR (foreign-alloc (ftype-sizeof ALLEGRO_COLOR))))

  (define (color->repr col)
    `(color 
       r: ,(ftype-ref ALLEGRO_COLOR (r) col)
       g: ,(ftype-ref ALLEGRO_COLOR (g) col)
       b: ,(ftype-ref ALLEGRO_COLOR (b) col)
       a: ,(ftype-ref ALLEGRO_COLOR (a) col)))

  (define (repr->color! repr col)
    (ftype-set! ALLEGRO_COLOR (r) col (cadr (memq 'r: repr)))
    (ftype-set! ALLEGRO_COLOR (g) col (cadr (memq 'g: repr)))
    (ftype-set! ALLEGRO_COLOR (b) col (cadr (memq 'b: repr)))
    (ftype-set! ALLEGRO_COLOR (a) col (cadr (memq 'a: repr))))

  (define-extern-procedure 
    albr_map_rgba (unsigned-8 unsigned-8 unsigned-8 unsigned-8 (* ALLEGRO_COLOR)) void)

  (define-extern-procedure 
    albr_map_rgba_f (float float float float (* ALLEGRO_COLOR)) void)

  (define-extern-procedure 
    albr_unmap_rgba ((* ALLEGRO_COLOR) (* ALLEGRO_COLOR)) void)

  (define-extern-procedure 
    albr_unmap_rgba_f ((* ALLEGRO_COLOR) (* ALLEGRO_COLOR)) void)

  (define (map-rgba r g b a)
    (albr_map_rgba r g b a +color-arg-0+)
    (color->repr +color-arg-0+))

  (define (map-rgba-f r g b a)
    (albr_map_rgba_f r g b a +color-arg-0+)
    (color->repr +color-arg-0+))

  (define (unmap-rgba repr)
    (repr->color! repr +color-arg-0+)
    (albr_unmap_rgba +color-arg-0+ +color-arg-1+)
    (map (lambda (x) (exact (truncate x))) (color->repr +color-arg-1+)))

  (define (unmap-rgba-f repr)
    (repr->color! repr +color-arg-0+)
    (albr_unmap_rgba_f +color-arg-0+ +color-arg-1+)
    (color->repr +color-arg-1+)))

