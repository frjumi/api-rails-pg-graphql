module Types
  class MutationType < Types::BaseObject

    # Создание компании
    field :create_company, Types::CompanyType, null: false do
      argument :name, String, required: true
      argument :location, String, required: true
    end

    def create_company(name:, location:)
      Company.create!(
        name: name,
        location: location
      )
    end

    # Создание вакансии
    field :create_job, Types::JobType, null: false do
      argument :name, String, required: true
      argument :place, String, required: true
      argument :company_id, ID, required: true
    end

    def create_job(name:, place:, company_id:)
      company = Company.find_by(id: company_id)

      raise GraphQL::ExecutionError, 'Company not found' unless company

      Job.create!(
        name: name,
        place: place,
        company: company
      )
    end

    # Создание соискателя
    field :create_geek, Types::GeekType, null: false do
      argument :name, String, required: true
      argument :stack, String, required: true
      argument :resume, String, required: true
    end

    def create_geek(name:, stack:, resume:)
      Geek.create!(
        name: name,
        stack: stack,
        resume: resume
      )
    end

    # Создание отклика
    field :create_apply, Types::ApplyType, null: false do
      argument :geek_id, ID, required: true
      argument :job_id, ID, required: true
      argument :read, Boolean, required: false, default_value: false
      argument :invited, Boolean, required: false, default_value: false
    end

    def create_apply(geek_id:, job_id:, read: false, invited: false)
      geek = Geek.find_by(id: geek_id)
      job = Job.find_by(id: job_id)

      raise GraphQL::ExecutionError, 'Geek not found' unless geek
      raise GraphQL::ExecutionError, 'Job not found' unless job

      Apply.create!(
        geek: geek,
        job: job,
        read: read,
        invited: invited
      )
    end

  end
end