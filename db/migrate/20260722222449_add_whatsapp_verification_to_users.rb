class AddWhatsappVerificationToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :telefono, :string
    add_column :users, :codigo_verificacion, :string
    add_column :users, :verificado, :boolean
  end
end
