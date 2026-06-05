require 'httparty'
require 'nokogiri'

class BedethequeScraper
  HEADERS = {
    "User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
    "Accept-Language" => "fr-FR,fr"
  }

  SERIES_URLS = {
    "Tintin" => "https://www.bedetheque.com/serie-106-BD-Tintin-Historique.html",
    "Asterix" => "https://www.bedetheque.com/serie-5-BD-Asterix.html",
    "Lucky Luke" => "https://www.bedetheque.com/serie-23-BD-Lucky-Luke.html",
    "Blake et Mortimer" => "https://www.bedetheque.com/serie-18-BD-Blake-et-Mortimer.html",
    "Gaston" => "https://www.bedetheque.com/serie-10-BD-Gaston.html",
    "Spirou" => "https://www.bedetheque.com/serie-2-BD-Spirou-et-Fantasio.html",
    "Blueberry" => "https://www.bedetheque.com/serie-1-BD-Blueberry.html",
    "Thorgal" => "https://www.bedetheque.com/serie-4-BD-Thorgal.html",
    "XIII" => "https://www.bedetheque.com/serie-11-BD-XIII.html",
    "Largo Winch" => "https://www.bedetheque.com/serie-16-BD-Largo-Winch.html",
    "Lanfeust" => "https://www.bedetheque.com/serie-9-BD-Lanfeust-de-Troy.html"
  }

  def scrape_all
    SERIES_URLS.each do |name, url|
      puts "\n=== #{name} ==="
      scrape_series(name, url)
      sleep(3)
    end
    puts "\nTotal: #{Bd.count} BD en base"
  end

  private

  def scrape_series(series_name, url)
    r = HTTParty.get(url, headers: HEADERS)
    return unless r.success?
    doc = Nokogiri::HTML(r.body)
    doc.css('.album-main').each do |album|
      begin
        titre_link = album.css('a.titre').first
        next unless titre_link
        titre_span = titre_link.css('span[itemprop="name"]').first
        next unless titre_span
        full_text = titre_span.text.strip
        volume = full_text[/^(\d+)/, 1]&.to_i
        title = full_text.gsub(/^\d+\s*\.\s*/, '').strip
        detail_url = titre_link['href']
        scrape_detail(detail_url, series_name, volume, title)
        sleep(1)
      rescue => e
        puts "  Erreur serie: #{e.message}"
      end
    end
  end

  def scrape_detail(url, series_name, volume, title)
    return if Bd.exists?(title: title, series: series_name, volume: volume)
    r = HTTParty.get(url, headers: HEADERS)
    return unless r.success?
    doc = Nokogiri::HTML(r.body)
    infos_text = doc.css('.infos').text.gsub(/\s+/, ' ').strip
    year = infos_text[/Depot legal :\s*(\d{2}\/\d{4})/, 1]&.split('/')&.last&.to_i
    writer = infos_text[/Scenario :\s*(.+?)(?=Dessin|Couleurs|Depot|Editeur|ISBN)/m, 1]&.strip
    illustrator = infos_text[/Dessin :\s*(.+?)(?=Couleurs|Depot|Editeur|ISBN)/m, 1]&.strip
    publisher = infos_text[/Editeur :\s*(.+?)(?=Format|ISBN|Planches)/m, 1]&.strip
    estimation_raw = infos_text[/Estimation :\s*(.+?)(?=Editeur|Format|ISBN)/m, 1]&.strip
    estimated_price = parse_price(estimation_raw)
    edition_info = doc.css('.info-edition').text.gsub(/\s+/, ' ').strip
    img = doc.css('.couv img').first
    cover_url = img ? img['src'] : nil
    cover_url = "https://www.bedetheque.com#{cover_url}" if cover_url&.start_with?('/')
    Bd.create!(title: title, series: series_name, volume: volume, year: year, publisher: publisher, writer: writer, illustrator: illustrator, condition: infos_text[0..500], edition_info: edition_info, estimated_price: estimated_price, cover_url: cover_url, scraped_at: Time.now)
    puts "  #{title} (#{year}) - #{estimated_price}EUR"
  rescue => e
    puts "    Detail error: #{e.message}"
  end

  def parse_price(text)
    return nil if text.nil? || text.empty?
    text = text.gsub(/[^\d]/, '')
    val = text.to_i
    val > 0 ? val : nil
  end
end
