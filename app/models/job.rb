class Job < ApplicationRecord
  belongs_to :company
  has_many :applies

  validates :name, presence: true,
            length: { maximum: 100 }

  validates :place, presence: true,
            length: { maximum: 100 }

  validates :company_id, numericality: {
    only_integer: true,
    greater_than: 0
  }

  validates_associated :company
end