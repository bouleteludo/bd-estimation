titles = ['Astérix le Gaulois', 'La Serpe dor', 'Astérix et les Goths', 'Astérix gladiateur', 'Le Tour de Gaule', 'Astérix et Cléopâtre', 'Le Combat des chefs', 'Astérix chez les Bretons', 'Astérix et les Normands', 'Astérix légionnaire']
prices = [60, 40, 35, 30, 30, 25, 25, 20, 20, 20]

Bd.where(series: 'Asterix').order(:volume).each_with_index do |bd, i|
  bd.update(title: titles[i], estimated_price: prices[i]) if titles[i]
  puts "#{bd.title}: #{bd.estimated_price}€"
end
