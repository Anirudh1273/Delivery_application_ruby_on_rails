class Order < ApplicationRecord
  belongs_to :customer, class_name: "User"
  belongs_to :courier, class_name: "User", optional: true

  enum :status, [ :pending, :assigned, :in_transit, :delivered ]

  validates :description, :pickup_address, :delivery_address, presence: true
end
