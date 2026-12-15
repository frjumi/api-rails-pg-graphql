# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :node, Types::NodeType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def node(id:)
      context.schema.object_from_id(id, context)
    end

    field :nodes, [Types::NodeType, null: true], null: true, description: "Fetches a list of objects given a list of IDs." do
      argument :ids, [ID], required: true, description: "IDs of the objects."
    end

    def nodes(ids:)
      ids.map { |id| context.schema.object_from_id(id, context) }
    end

    # Add root-level fields here.
    # They will be entry points for queries on your schema.

    # Тестовый запрос
    field :test_field, String, null: false

    def test_field
      "Hello World!"
    end

    # Все компании
    field :all_companies, [Types::CompanyType], null: false do
      argument :size, Integer, required: false, default_value: 15
    end

    def all_companies(size:)
      Company.order(:id).limit(size)
    end

    # Одна компания по ID
    field :company, Types::CompanyType, null: true do
      argument :id, ID, required: true
    end

    def company(id:)
      Company.find_by(id: id)
    end

    # Все вакансии
    field :all_jobs, [Types::JobType], null: false do
      argument :size, Integer, required: false, default_value: 15
    end

    def all_jobs(size:)
      Job.order(:id).limit(size)
    end

    # Одна вакансия
    field :job, Types::JobType, null: true do
      argument :id, ID, required: true
    end

    def job(id:)
      Job.find_by(id: id)
    end

    # Все соискатели
    field :all_geeks, [Types::GeekType], null: false do
      argument :size, Integer, required: false, default_value: 15
    end

    def all_geeks(size:)
      Geek.order(:id).limit(size)
    end

    # Один соискатель
    field :geek, Types::GeekType, null: true do
      argument :id, ID, required: true
    end

    def geek(id:)
      Geek.find_by(id: id)
    end

    # Все отклики
    field :all_applies, [Types::ApplyType], null: false do
      argument :size, Integer, required: false, default_value: 15
    end

    def all_applies(size:)
      Apply.order(:id).limit(size)
    end

    # Один отклик
    field :apply, Types::ApplyType, null: true do
      argument :id, ID, required: true
    end

    def apply(id:)
      Apply.find_by(id: id)
    end



  end
end
