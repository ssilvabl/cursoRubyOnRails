Rails.application.routes.draw do

  # RUTAS DISPONIBLES
  get "/bienvenido", to: "home#index" # Ruta de Bienvenida
  # Establecer el root_path(ruta principal)
  root to: "home#index"
  get "/payments/new", to: "payments#new" # Ruta para la creación de pagos
  # Enviar a la ruta un id, un comodin
  get "/payments/:id", to: "payments#show" # Ruta para mostrar registros
  get "/payments/:id/edit", to: "payments#edit" # Ruta para editar registros

  # Establecer hacia donde se envía la información del registro existente y pasa la ruta
  patch "/payments/:id", to: "payments#update", as: :payment
  # Establecer hacia donde se envía la información del nuevo registro
  post "/payments", to: "payments#create"
  # Establecer ruta para eliminar registros con el verbo delete de HTTP
  delete "/payments/:id", to: "payments#destroy"
  
end
