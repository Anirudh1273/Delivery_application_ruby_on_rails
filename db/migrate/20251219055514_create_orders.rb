class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :description
      t.string :pickup_address
      t.string :delivery_address
      t.integer :status, default: 0
      t.references :customer, null: true, foreign_key: { to_table: :users }
      t.references :courier, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
