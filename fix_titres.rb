corrections = {
  'Asterix' => ['Astérix le Gaulois', 'La Serpe dor', 'Astérix et les Goths', 'Astérix gladiateur', 'Le Tour de Gaule', 'Astérix et Cléopâtre', 'Le Combat des chefs', 'Astérix chez les Bretons', 'Astérix et les Normands', 'Astérix légionnaire'],
  'Tintin' => ['Tintin au pays des Soviets', 'Tintin au Congo', 'Tintin en Amérique', 'Les Cigares du Pharaon', 'Le Lotus Bleu', 'LOreille cassée', 'LIle Noire', 'Le Sceptre dOttokar', 'Le Crabe aux pinces dor', 'LEtoile Mysterieuse'],
  'Lucky Luke' => ['La Mine dor de Dick Digger', 'Rodeo', 'Arizona', 'Sous le ciel de lOuest', 'Lucky Luke contre Pat Poker', 'Hors-la-loi', 'LElixir du docteur Doxey', 'Phil Defer', 'Des rails sur la prairie', 'Alerte aux Pieds-Bleus'],
  'Blake et Mortimer' => ['Le Secret de lEspadon 1', 'Le Secret de lEspadon 2', 'Le Mystere de la Grande Pyramide 1', 'Le Mystere de la Grande Pyramide 2', 'La Marque jaune', 'LEnigme de lAtlantide', 'S.O.S. Meteores', 'Le Piege diabolique', 'Les 3 Formules du professeur Sato 1', 'Les 3 Formules du professeur Sato 2']
}
corrections.each do |series, titles|
  Bd.where(series: series).order(:volume).each_with_index do |bd, i|
    bd.update(title: titles[i]) if titles[i]
  end
end
puts 'OK'
