series_data = {
  'Tintin' => ['Tintin au pays des Soviets', 'Tintin au Congo', 'Tintin en Amerique', 'Les Cigares du Pharaon', 'Le Lotus Bleu', 'LOreille cassee', 'LIle Noire', 'Le Sceptre dOttokar', 'Le Crabe aux pinces dor', 'LEtoile Mysterieuse'],
  'Asterix' => ['Asterix le Gaulois', 'La Serpe dor', 'Asterix et les Goths', 'Asterix gladiateur', 'Le Tour de Gaule', 'Asterix et Cleopatre', 'Le Combat des chefs', 'Asterix chez les Bretons', 'Asterix et les Normands', 'Asterix legionnaire'],
  'Lucky Luke' => ['La Mine dor de Dick Digger', 'Rodeo', 'Arizona', 'Sous le ciel de lOuest', 'Lucky Luke contre Pat Poker', 'Hors-la-loi', 'LElixir du docteur Doxey', 'Phil Defer', 'Des rails sur la prairie', 'Alerte aux Pieds-Bleus'],
  'Blake et Mortimer' => ['Le Secret de lEspadon 1', 'Le Secret de lEspadon 2', 'Le Mystere de la Grande Pyramide 1', 'Le Mystere de la Grande Pyramide 2', 'La Marque jaune', 'LEnigme de lAtlantide', 'S.O.S. Meteores', 'Le Piege diabolique', 'Les 3 Formules du professeur Sato 1', 'Les 3 Formules du professeur Sato 2']
}

prices = {
  'Tintin' => [5000, 3000, 2500, 2000, 1800, 1500, 1200, 1000, 900, 800],
  'Asterix' => [120, 80, 60, 50, 45, 45, 40, 40, 35, 35],
  'Lucky Luke' => [90, 60, 50, 45, 40, 40, 35, 35, 30, 30],
  'Blake et Mortimer' => [80, 70, 60, 55, 50, 45, 40, 40, 35, 35]
}

series_data.each do |series, titles|
  titles.each_with_index do |title, i|
    Bd.create!(
      title: title, series: series, volume: i + 1,
      year: 1950 + i, estimated_price: prices.dig(series, i) || 25,
      publisher: 'Casterman', cover_url: ''
    )
  end
end

puts "#{Bd.count} BD creees"
