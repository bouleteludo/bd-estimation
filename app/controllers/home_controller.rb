class HomeController < ApplicationController
  def index
  end

  def contact
  end

  def mentions
  end

  def show
    @bd = Bd.find(params[:id])
  end

  def send_contact
    contact = Contact.create!(
      name: params[:name],
      email: params[:email],
      phone: params[:phone],
      address: params[:address],
      message: params[:message]
    )
    ContactMailer.estimation_request(contact).deliver_now
    redirect_to root_path, notice: "✅ Demande envoyée ! Nous vous répondons sous 24h."
  end
end
