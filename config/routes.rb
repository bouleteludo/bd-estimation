Rails.application.routes.draw do
  root "home#index"
  get "contact", to: "home#contact"
  get "mentions", to: "home#mentions"
  get "bd/:id", to: "home#show", as: :bd
  post "send_contact", to: "home#send_contact"
end
