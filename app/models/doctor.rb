class Doctor < ApplicationRecord
  scope :available, -> { where(is_available: true) }
end
