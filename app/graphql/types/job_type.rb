module Types
  class JobType < Types::BaseObject
    description "Job type"

    field :id, ID, null: false
    field :name, String, null: false
    field :place, String, null: false
    field :company_id, ID, null: false
    field :deleted, Boolean, null: false

    field :company, Types::CompanyType, null: false
    field :applies, [Types::ApplyType], null: false
  end
end