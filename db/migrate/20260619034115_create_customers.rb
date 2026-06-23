class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :name
      t.string :phone
      t.string :email_addr
      t.text :notes

      t.timestamps
    end
  end
end
