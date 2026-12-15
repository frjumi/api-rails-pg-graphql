class Apply < ApplicationRecord
  belongs_to :geek
  belongs_to :job

  validates :job_id, numericality: {
    only_integer: true,
    greater_than: 0
  }

  validates :geek_id, numericality: {
    only_integer: true,
    greater_than: 0
  }

  validates :read, inclusion: {
    in: [true, false]
  }

  validates :invited, inclusion: {
    in: [true, false]
  }

  validates_associated :geek, :job
end