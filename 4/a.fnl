(io.input "./input2")
(var line nil)
  

(fn find-shortest-program [barcode program]
  (if (= 1 (length barcode))
    barcode
    (do
      (var program program)
      (var prog-idx 0)
      (var fixed false)
      (each [bchar (string.gmatch barcode ".") &until fixed]
        (set prog-idx (+ (% prog-idx (length program)) 1))
        (let [pchar (string.sub program prog-idx prog-idx)]
          ; (print prog-idx pchar bchar)
          (if (~= pchar bchar) (do
            (case [pchar bchar]
              ["?" _] (do
                (set program (.. (string.sub program 0 (- prog-idx 1)) bchar (string.sub program (+ 1 prog-idx) )))) ; replace pchar w bchar
              [_ "?"] nil ; no-op
              [_ _] (do
                ; (print program "failed on" bchar "at" prog-idx pchar barcode
                ;  "...calling again with"                    (string.sub barcode 1 (+ (length program) 1))) 
                (set program (find-shortest-program barcode (string.sub barcode 1 (+ (length program) 1))))
                (set fixed true))
            ))
          )
        )
      )
      program
    )
  )
)
(var total 0)
(set line (io.read "*line"))
(while (~= nil line)
  (local ans (find-shortest-program line "?"))
  (set total (+ total (length ans)))
  (set line (io.read "*line")))
(print total)
