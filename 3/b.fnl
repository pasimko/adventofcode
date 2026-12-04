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
      (for [row-jdx row-idx (length row)]
        (for [char-jdx (+ char-idx 1) (length row)]
          (case [(. (. grid row-jdx) char-jdx)] ["#"] (do
            (let [right-offset (- char-jdx char-idx)]
              (let [down-offset (- row-jdx row-idx)]
                (if (>= (length grid) (+ row-jdx right-offset)) ; Bottom right doesn't go too far down
                  (if (<= 1 (- char-idx down-offset)) ; Bottom left doesn't go too far left
                    (case [(. (. grid (+ row-jdx right-offset)) (- char-jdx down-offset))] ["#"] (do ; bottom right corner
                      (case [(. (. grid (+ row-idx right-offset)) (- char-idx down-offset))] ["#"] (do ; bottom left corner
                        (print "GIGABERRY")))))))))))))))))
; ..#....
; ....#..
; .#....#
; ...#...
; #....#.
; ..#....
; ....#..
