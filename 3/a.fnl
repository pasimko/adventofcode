; Each pair has a pair it "needs" to become a square
; That'd be O(n^2)
;
;

(local grid [])

(var line nil)

(io.input "./input")
(set line (io.read "*line"))
(while (~= nil line)
  (print line)
  (table.insert grid (icollect [c (string.gmatch line ".")] c))
  (set line (io.read "*line")))

(each [row-idx row (ipairs grid)]
  (each [char-idx char (ipairs row)]
    (case [char] ["#"] (do
      (for [char-jdx (+ char-idx 1) (length row)]
        (case [(. row char-jdx)] ["#"] (do
          (let [size (- char-jdx char-idx)]
            (if (>= (length grid) (+ size row-idx))
              (case [(. (. grid (+ row-idx size)) char-idx)] ["#"] (do ; bottom left corner
                (case [(. (. grid (+ row-idx size)) char-jdx)] ["#"] (do ; bottom right corner
                  (print "GIGABERRY"))))))))))))))
