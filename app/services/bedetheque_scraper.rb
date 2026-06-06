require 'httparty'
require 'nokogiri'

class BedethequeScraper
  HEADERS = {"User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36", "Accept-Language" => "fr-FR,fr"}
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
    SERIES_URLS.each { |name, url| scrape_series(name, url); sleep(3) }
    puts "Total: #{Bd.count} BD"
  end

  def scrape_series(name, url)
    puts "=== #{name} ==="
    r = HTTParty.get(url, headers: HEADERS)
    return unless r.success?
    doc = Nokogiri::HTML(r.body)
    doc.css('.album-main').each do |album|
      link = album.css('a.titre').first
      next unless link
      span = link.css('span[itemprop="name"]').first
      next unless span
      txt = span.text.strip
      vol = txt[/^\d+/]&.to_i
      title = txt.gsub(/^\d+\s*\.\s*/, '').strip
      detail = link['href']
      next if Bd.exists?(title: title, series: name)
      begin
        dr = HTTParty.get(detail, headers: HEADERS)
        ddoc = Nokogiri::HTML(dr.body)
        img = ddoc.css('.couv img').first
        cover = img ? img['src'] : nil
        cover = "https://www.bedetheque.com#{cover}" if cover&.start_with?('/')
        Bd.create!(title: title, series: name, volume: vol, cover_url: cover)
        puts "  #{title}"
      rescue => e
        puts "  Erreur: #{e.message}"
      end
      sleep(1)
    end
  end
end
