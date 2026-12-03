(local program "byoobryorrbbvorbrvryvrvyvbbobbbbvborybyryyovborrbbrvvrrrrbboryroooyyrborbybbbrvvyobvybrbrrrorrybrvbrrroobbbobrbyovyvvrvybybbyyrrrbbvybbbrrrvobovbbrbvyryyybyobyrvybbrvbrbbbryorybrobrvboyyyoovbboryvbvrbbvborrboovobrorrrvyoryyvbvrbyyvryrorvbbbrvbrbyoorrvoobvryyvryyyyvooryrbbbbbobbyyvvrrryyobbbbbryyrbybrrrorrobyrvyyyoovybobbbbbroobyoyrrobryboyrbroyyvyyorobbyrrobrrbrrrorvovryvoorvvvyrbbbybbvrvvbbrbyroybyvvrrbbvrvbbvrrvorrryrbbrvboybrybobbyorbvbrbrrbbyorryyyrobobryoyvbboobbvboorvryooybvvobbrrybryyroyrrbryoroybrrybrvooybobbyrrrobrbvroryrroyrooobovrybbrobyrobrroryyrryoybrrryovvryrrbovbbovbbybyrvvorovboroyryvbvvvyobbrbbvyoovbvvvborybrbyyroobyvoovvoyyyvrovrororvovbbyrbybbbbyobborvvbyooryrvbrvroovrrbvvyyvyovryvyvbybvrrrbyrobrvvoboryybrrbrborvvvyyyrorbyrrrobyvbrrbbyroobrybrybyobyovyrobyrrbybrbrbvvbrbrbyrrvrbyvvvvrobbbybyrobryobovryyrybbvoryyrooybrvoyrrvoybybrvbbbrbrbrrrbrrbbrbybbrvvvybyvroyyrryybrrrryorbobbrrrvbrbbbbboyrrvobyyyobvvoovyobrooyrvbyvor")
; (local program "vrvbvg")
; count the vs, then count the :e

(local indices {})
(for [idx 1 (length "roygbv")]
  (tset indices (string.sub "roygbv" idx idx) idx))

(local indices-for-sorting {})
(for [idx 1 (length "rvbgyo")]
  (tset indices-for-sorting (string.sub "rvgbyo" idx idx) idx)
)
(local positions {})


; program.sort
; sort the program according to the indices-for-sorting
(local program-as-array [])
(each [char (string.gmatch program ".")]
  (table.insert program-as-array char))

(table.sort program-as-array
  (lambda [a b]
    (< (. indices-for-sorting a) (. indices-for-sorting b))))

(print (length program-as-array))

(var distance-traveled 0)
(var a 1)
(for [idx 1 (length program-as-array)]
  (let [b (. indices (. program-as-array idx))]
    (let [distance (% (- b a) 6)]
      (if (= 0 distance)
        (set distance-traveled (+ distance-traveled 6))
        (set distance-traveled (+ distance-traveled distance)))
      ; (print distance)
    (set a b))))

(print distance-traveled)
