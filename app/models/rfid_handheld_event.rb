# frozen_string_literal: true

class RfidHandheldEvent < ApplicationRecord
  belongs_to :operator, class_name: "User", optional: true
end
