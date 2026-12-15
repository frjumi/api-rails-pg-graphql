class Geek < ApplicationRecord
  has_many :applies

  validates :name, presence: true,
            length: { maximum: 100 }

  validates :stack, presence: true,
            length: { maximum: 255 }

  validates :resume, length: { maximum: 5000 }
end