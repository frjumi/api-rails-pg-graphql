Rails.application.routes.draw do
  post "/graphql", to: "graphql#execute"
  get "/graphql", to: "graphql#execute"

  scope module: 'api' do
    namespace :v1 do

      # Вакансии
      resources :jobs do
        resources :applies, only: [:index]
        resources :geeks, only: [:index]
      end

      # Компании
      resources :companies do
        resources :jobs
        resources :applies, only: [:index]
        resources :geeks, only: [:index]

        member do
          put :restore
        end
      end

      # Соискатели
      resources :geeks do
        resources :applies, only: [:index]

        member do
          get :read_applies
          get :invited_applies
          put :resume
        end
      end

      # Отклики
      resources :applies do

        member do
          put :mark_read
          put :invite
          put :reject
        end

        collection do
          get :read
          get :unread
          get :invited
          get :rejected
        end

      end

      match '/:id/mark_deleted',
            to: 'companies#mark_deleted',
            via: :put
    end
  end

  if Rails.env.development?
    mount GraphiQL::Rails::Engine,
          at: "/graphiql",
          graphql_path: "/graphql"
  end

  # Обработка неизвестных маршрутов
  match '*path', to: 'application#catch_404', via: :all

end