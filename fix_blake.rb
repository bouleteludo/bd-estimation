titles = ['Le Secret de lEspadon 1', 'Le Secret de lEspadon 2', 'Le Mystere de la Grande Pyramide 1', 'Le Mystere de la Grande Pyramide 2', 'La Marque jaune', 'LEnigme de lAtlantide', 'S.O.S. Meteores', 'Le Piege diabolique', 'Les 3 Formules du professeur Sato 1', 'Les 3 Formules du professeur Sato 2']
prices = [45, 40, 35, 30, 40, 30, 25, 25, 20, 20]

Bd.where(series: 'Blake et Mortimer').order(:volume).each_with_index do |bd, i|
  bd.update(title: titles[i], estimated_price: prices[i]) if titles[i]
  puts "#{bd.title}: #{bd.estimated_price}€"
end
