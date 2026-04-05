# frozen_string_literal: true

class PackingListHeader < ApplicationRecord
  belongs_to :kd_shipment, optional: true
  belongs_to :uploaded_by, class_name: "User", optional: true
  has_many :packing_list_items, dependent: :destroy

  validates :packing_list_no, presence: true
end
