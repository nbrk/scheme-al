(load-shared-object "libscheme_nuklear_bridge.so")

(library (nk)
  (export input-begin
          input-end
          (rename (begin* begin)) ; NOTE: exporting `begin' identifier (use as nk:begin))
          end)
  (import (except (chezscheme)))

  (define-syntax define-extern-procedure
    (syntax-rules ()
      ((_ name (arg ...) ret)
       (define name
         (foreign-procedure (symbol->string 'name) (arg ...) ret)))))

  (define-extern-procedure nk_input_begin (uptr) void)
  (define-extern-procedure nk_input_end (uptr) void)
  (define-extern-procedure nkbr_begin (uptr string float float float float unsigned-int) boolean)
  (define-extern-procedure nk_end (uptr) void)

  (define (input-begin ctx)
    (nk_input_begin (car ctx)))

  (define (input-end ctx)
    (nk_input_end (car ctx)))

  (define (begin* ctx title x y w h flags)
    (nkbr_begin (car ctx) title (inexact x) (inexact y) (inexact w) (inexact h) flags))

  (define (end ctx)
    (nk_end (car ctx)))

  )
