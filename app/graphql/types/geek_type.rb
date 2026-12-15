module Types
  class GeekType < Types::BaseObject
    description "Geek type"

    field :id, ID, null: false
    field :name, String, null: false
    field :stack, String, null: false
    field :resume, String
    field :applies, [Types::ApplyType], null: false
  end
end