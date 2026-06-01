(load-shared-object "liballegro.so")
(load-shared-object "libscheme_allegro5_bridge.so")

(library (al internal)
  (export define-extern-procedure
          make-al-guarded-object
          reclaim-al-guarded-objects)
  (import (chezscheme))

  (define-syntax define-extern-procedure
    (syntax-rules ()
      ((_ name (arg ...) ret)
       (define name
         (foreign-procedure (symbol->string 'name) (arg ...) ret)))))

  ;;;
  ;;; Guardian for external heap objects.
  ;;;
  (define *al-guardian* (make-guardian))

  ;;;
  ;;; Hashtable of finalizers for external resources (reclaim).
  ;;;
  (define +finalizers+ (make-hash-table))

  ;;;
  ;;; Register external resources with the guardian, set the finalizer.
  ;;;
  (define-syntax make-al-guarded-object
    (syntax-rules ()
      ((_ objtag uptr finalizer)
       (let* ([obj (cons uptr objtag)])
         (*al-guardian* obj)
         (hashtable-set! +finalizers+ objtag finalizer)
         obj))))

  (define (reclaim-al-guarded-objects)
    (let loop ()
      (let ([obj (*al-guardian*)])
        (when obj
          (let* ([tag (cdr obj)]
                [uptr (car obj)]
                [finalizer 
                  (cdr (hashtable-ref-cell +finalizers+ tag))])
            (when (procedure? finalizer)
              (finalizer uptr))
;            (case tag 
;              ;;
;              ;; Dispatch underlying destroy/free based on the object tag.
;              ;;
;              ((display) (al_destroy_display uptr))
;              ((queue) (al_destroy_event_queue uptr))
;              )
            )
          (loop))))))

