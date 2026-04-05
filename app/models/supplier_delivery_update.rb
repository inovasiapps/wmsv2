# frozen_string_literal: true

class SupplierDeliveryUpdate < ApplicationRecord
  belongs_to :carrier, class_name: "CarCarrier"
  belongs_to :delivery_order, optional: true
  belongs_to :outbound_order, optional: true
  belongs_to :updated_by, class_name: "User", optional: true
  has_many :supplier_delivery_photos, dependent: :destroy
end
