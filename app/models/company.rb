class Company < ApplicationRecord
  has_many :jobs

  validates :name, presence: true,
            length: { maximum: 100 }

  validates :location, presence: true,
            length: { maximum: 100 }
  def delete_company
    update(deleted: true)
  end
end