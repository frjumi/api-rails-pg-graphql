module Types
  class CompanyType < Types::BaseObject
    description "Company type"

    field :id, ID, null: false
    field :name, String, null: false
    field :location, String, null: false
    field :deleted, Boolean, null: false

    field :jobs, [Types::JobType], null: false
  end
end