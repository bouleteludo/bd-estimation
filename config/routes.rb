Rails.application.routes.draw do
  root "home#index"
  get "contact", to: "home#contact"
  post "send_contact", to: "home#send_contact"
end
