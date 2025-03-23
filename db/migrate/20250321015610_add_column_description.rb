class AddColumnDescription < ActiveRecord::Migration[8.0]
  def change
    add_column :payments, :description, :string
  end
end
