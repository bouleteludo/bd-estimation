titles = ['La Mine dor de Dick Digger', 'Rodeo', 'Arizona', 'Sous le ciel de lOuest', 'Lucky Luke contre Pat Poker', 'Hors-la-loi', 'LElixir du docteur Doxey', 'Phil Defer', 'Des rails sur la prairie', 'Alerte aux Pieds-Bleus']
prices = [50, 35, 30, 25, 25, 20, 20, 18, 18, 15]

Bd.where(series: 'Lucky Luke').order(:volume).each_with_index do |bd, i|
  bd.update(title: titles[i], estimated_price: prices[i]) if titles[i]
  puts "#{bd.title}: #{bd.estimated_price}€"
end
