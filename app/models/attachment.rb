# frozen_string_literal: true

class Attachment < ApplicationRecord
  belongs_to :uploaded_by, class_name: "User"
end
