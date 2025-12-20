json.extract! order, :id, :description, :pickup_address, :delivery_address, :status, :customer_id, :courier_id, :created_at, :updated_at
json.url order_url(order, format: :json)
