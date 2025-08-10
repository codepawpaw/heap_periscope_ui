# frozen_string_literal: true

HeapPeriscopeUi::Engine.routes.draw do
  resources :reports, only: [:index, :show]
  get 'dashboard', to: 'dashboard#index', as: :dashboard 

  root to: "dashboard#index"
end