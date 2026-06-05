class HomeController < ApplicationController
  def index
  end

  def search
    q = params[:q].to_s.strip
    if q.present?
      @results = Bd.where("title LIKE ? OR series LIKE ? OR condition LIKE ?", "%#{q}%", "%#{q}%", "%#{q}%")
                   .order(series: :asc, volume: :asc)
                   .limit(50)
    else
      @results = Bd.none
    end
  end

  def show
    @bd = Bd.find(params[:id])
  end

  def scrape
    BedethequeScraper.new.scrape_all
    redirect_to root_path, notice: "Scraping terminé ! #{Bd.count} BD en base."
  def contact
  end

  def send_contact
    # Ici on traitera l'envoi
    redirect_to root_path, notice: "Message envoyé !"
  end
  end
end
