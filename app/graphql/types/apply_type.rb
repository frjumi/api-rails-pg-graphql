module Types
  class ApplyType < Types::BaseObject
    description "Apply type"

    field :id, ID, null: false
    field :job_id, ID, null: false
    field :geek_id, ID, null: false
    field :read, Boolean, null: false
    field :invited, Boolean, null: false

    field :job, Types::JobType, null: false
    field :geek, Types::GeekType, null: false
  end
end