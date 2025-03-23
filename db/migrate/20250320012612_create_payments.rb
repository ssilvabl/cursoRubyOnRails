# Fichero de Migraciones / Actualizaciones de la estructura de la DB
class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.string :name
      t.float :amount
      t.string :description
      t.integer :status

      t.timestamps
    end
  end
end
