class Api::V1::JobsController < ApplicationController

  before_action :set_job, only: [:show, :update, :destroy]

  # Получение всех вакансий или вакансий конкретной компании
  def index
    if params[:company_id]
      @jobs = Company.find(params[:company_id]).jobs.where(deleted: false)
    else
      @jobs = Job.where(deleted: false)
    end

    # Фильтрация по названию вакансии
    if params[:name].present?
      @jobs = @jobs.where(
        "name ILIKE ?", "%#{params[:name]}%"
      )
    end

    # Фильтрация по месту работы
    if params[:place].present?
      @jobs = @jobs.where(
        "place ILIKE ?", "%#{params[:place]}%"
      )
    end

    render json: { jobs: @jobs },
           except: [:id, :created_at, :updated_at]
  end

  # Получение одной вакансии
  def show
    render json: @job
  end

  # Создание вакансии
  def create
    @job = Job.new(job_params)

    if @job.save
      render json: @job.as_json, status: :created
    else
      render json: {
        errors: @job.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Редактирование вакансии
  def update
    if @job.update(job_params)
      render json: @job
    else
      render json: @job.errors,
             status: :unprocessable_entity
    end
  end

  # Удаление вакансии
  def destroy
    if @job.update(deleted: true)
      render json: {
        deleted_job: @job,
        code: 200,
        status: :success
      }
    else
      render json: {
        errors: @job.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  # Поиск вакансии
  def set_job
    jobs = Job.where(deleted: false)

    if params[:company_id].present?
      jobs = jobs.where(company_id: params[:company_id])
    end

    @job = jobs.find(params[:id])
  end

  # Разрешённые параметры вакансии
  def job_params
    params.permit(:place, :company_id, :name)
  end

end