(local program "byoobryorrbbvorbrvryvrvyvbbobbbbvborybyryyovborrbbrvvrrrrbboryroooyyrborbybbbrvvyobvybrbrrrorrybrvbrrroobbbobrbyovyvvrvybybbyyrrrbbvybbbrrrvobovbbrbvyryyybyobyrvybbrvbrbbbryorybrobrvboyyyoovbboryvbvrbbvborrboovobrorrrvyoryyvbvrbyyvryrorvbbbrvbrbyoorrvoobvryyvryyyyvooryrbbbbbobbyyvvrrryyobbbbbryyrbybrrrorrobyrvyyyoovybobbbbbroobyoyrrobryboyrbroyyvyyorobbyrrobrrbrrrorvovryvoorvvvyrbbbybbvrvvbbrbyroybyvvrrbbvrvbbvrrvorrryrbbrvboybrybobbyorbvbrbrrbbyorryyyrobobryoyvbboobbvboorvryooybvvobbrrybryyroyrrbryoroybrrybrvooybobbyrrrobrbvroryrroyrooobovrybbrobyrobrroryyrryoybrrryovvryrrbovbbovbbybyrvvorovboroyryvbvvvyobbrbbvyoovbvvvborybrbyyroobyvoovvoyyyvrovrororvovbbyrbybbbbyobborvvbyooryrvbrvroovrrbvvyyvyovryvyvbybvrrrbyrobrvvoboryybrrbrborvvvyyyrorbyrrrobyvbrrbbyroobrybrybyobyovyrobyrrbybrbrbvvbrbrbyrrvrbyvvvvrobbbybyrobryobovryyrybbvoryyrooybrvoyrrvoybybrvbbbrbrbrrrbrrbbrbybbrvvvybyvroyyrryybrrrryorbobbrrrvbrbbbbboyrrvobyyyobvvoovyobrooyrvbyvor")
(local indices {})
(for [idx 1 (length "roygbv")]
  (tset indices (string.sub "roygbv" idx idx) idx)
)
(local positions {})

(print program)
(var distance-traveled 0)
(var a 1)

(for [idx 1 (length program)]
  (let [b (. indices (string.sub program idx idx))]
    (let [distance (% (- b a) 6)]
      (if (= 0 distance)
        (set distance-traveled (+ distance-traveled 6))
        (set distance-traveled (+ distance-traveled distance)))
      (print distance)
    (set a b))))

(print distance-traveled)
