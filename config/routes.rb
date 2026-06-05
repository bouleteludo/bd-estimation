Rails.application.routes.draw do
  root "home#index"
  get "search", to: "home#search"
  get "bd/:id", to: "home#show", as: :bd
  get "contact", to: "home#contact"
  post "send_contact", to: "home#send_contact"
  get "scrape", to: "home#scrape"
end
