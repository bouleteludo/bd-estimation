class ContactMailer < ApplicationMailer
  default to: "ludo172300@gmail.com"

  def estimation_request(contact)
    @contact = contact
    mail(from: contact.email, subject: "Nouvelle demande d'estimation de #{contact.name}")
  end
end
