class Api::V1::GeeksController < ApplicationController

  before_action :set_geek,
                only: [:show, :update, :destroy,
                       :read_applies, :invited_applies, :resume]

  # Получение всех соискателей с фильтрацией
  def index
    @geeks = Geek.all

    # Получение соискателей одной вакансии
    if params[:job_id].present?
      @geeks = @geeks.joins(:applies).where(
        applies: { job_id: params[:job_id] }
      )
    end

    # Получение соискателей одной компании
    if params[:company_id].present?
      @geeks = @geeks.joins(applies: :job).where(
        jobs: { company_id: params[:company_id] }
      )
    end

    # Фильтрация по имени
    if params[:name].present?
      @geeks = @geeks.where(
        "geeks.name ILIKE ?", "%#{params[:name]}%"
      )
    end

    # Фильтрация по стеку технологий
    if params[:stack].present?
      @geeks = @geeks.where(
        "geeks.stack ILIKE ?", "%#{params[:stack]}%"
      )
    end

    render json: @geeks.distinct
  end

  # Получение одного соискателя
  def show
    render json: @geek
  end

  # Создание соискателя
  def create
    @geek = Geek.new(geek_params)

    if @geek.save
      render json: @geek, status: :created
    else
      render json: {
        errors: @geek.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Редактирование данных соискателя
  def update
    if @geek.update(geek_params)
      render json: @geek
    else
      render json: {
        errors: @geek.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Удаление соискателя
  def destroy
    @geek.applies.destroy_all
    @geek.destroy

    head :no_content
  end

  # Все прочитанные отклики соискателя
  def read_applies
    render json: @geek.applies.where(read: true)
  end

  # Все приглашения соискателя
  def invited_applies
    render json: @geek.applies.where(invited: true)
  end

  # Прикрепление или изменение резюме
  def resume
    if @geek.update(resume_params)
      render json: @geek
    else
      render json: {
        errors: @geek.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  # Поиск соискателя
  def set_geek
    @geek = Geek.find(params[:id])
  end

  # Разрешённые параметры соискателя
  def geek_params
    params.permit(:name, :stack, :resume)
  end

  # Параметры резюме
  def resume_params
    params.permit(:resume)
  end

end