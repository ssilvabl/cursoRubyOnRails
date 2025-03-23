class PaymentsController < ApplicationController
    # Generar acciones

    # Acción para crear un registro a partir de un formulario
    def new
        # Instanciar nueva variable
        @payment = Payment.new # Crear un nuevo objeto de tipo pago vacío
    end


    # Acción para guardar lo que se envió en el formulario de pago
    def create
        # Crear un nuevo registro con el método create() de la clase Payment
        @payment = Payment.create(name: params[:payment][:name], content: params[:payment][:content], amount: params[:payment][:amount], description: params[:payment][:description]) # Se le debe pasar un hash o diccionario como parámetro
        # Redireccionar
        redirect_to @payment
    end


    # Acción para mostrar y buscar registros
    def show
        # Buscar el registro por id
        @payment = Payment.find(params[:id])
    end


    # Acción para editar un registro
    def edit
        # Editar un registro por id
        @payment = Payment.find(params[:id])
    end

    # Acción para ejecutar la actualización de un registro
    def update
        # Buscar el registro
        @payment = Payment.find(params[:id])
        # Actualizar un nuevo registro con el método update() del objeto payment
        # Se le debe pasar un hash o diccionario como parámetro de los datos a guardar
        @payment.update(name: params[:payment][:name], content: params[:payment][:content], amount: params[:payment][:amount], description: params[:payment][:description])
        # Redireccionar
        redirect_to @payment
    end

    # Acción para eliminar un registro
    def destroy
        # Instrucciones
        # Obtener el id del registro
        @payment = Payment.find(params[:id])
        # Destruir el registro que tiene ese id
        @payment.destroy
        # Redireccionar a la ruta principal
        redirect_to root_path
    end

end
