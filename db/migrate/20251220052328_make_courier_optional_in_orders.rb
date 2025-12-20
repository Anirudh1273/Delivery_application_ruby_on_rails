class MakeCourierOptionalInOrders < ActiveRecord::Migration[8.1]
  def change
    change_column_null :orders, :courier_id, true
  end
end
