# frozen_string_literal: true

class VehicleImport < ApplicationRecord
  belongs_to :imported_by, class_name: "User", optional: true
end
