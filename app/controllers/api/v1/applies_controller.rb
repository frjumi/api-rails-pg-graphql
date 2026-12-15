class Api::V1::AppliesController < ApplicationController

  before_action :set_apply,
                only: [:show, :update, :destroy,
                       :mark_read, :invite, :reject]

  # Получение всех откликов с фильтрацией
  def index
    @applies = Apply.all

    # Фильтрация по вакансии
    if params[:job_id].present?
      @applies = @applies.where(job_id: params[:job_id])
    end

    # Фильтрация по соискателю
    if params[:geek_id].present?
      @applies = @applies.where(geek_id: params[:geek_id])
    end

    # Фильтрация по компании
    if params[:company_id].present?
      @applies = @applies.joins(:job).where(
        jobs: { company_id: params[:company_id] }
      )
    end

    # Фильтрация по признаку прочтения
    if params.key?(:read)
      read_value = ActiveModel::Type::Boolean.new.cast(params[:read])
      @applies = @applies.where(read: read_value)
    end

    # Фильтрация по признаку приглашения
    if params.key?(:invited)
      invited_value = ActiveModel::Type::Boolean.new.cast(params[:invited])
      @applies = @applies.where(invited: invited_value)
    end

    render json: @applies
  end

  # Получение одного отклика
  def show
    render json: @apply
  end

  # Создание отклика
  def create
    @apply = Apply.new(apply_params)

    if @apply.save
      render json: @apply, status: :created
    else
      render json: {
        errors: @apply.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Редактирование отклика
  def update
    if @apply.update(apply_params)
      render json: @apply
    else
      render json: {
        errors: @apply.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Удаление отклика
  def destroy
    @apply.destroy

    head :no_content
  end

  # Все прочитанные отклики
  def read
    render json: Apply.where(read: true)
  end

  # Все непрочитанные отклики
  def unread
    render json: Apply.where(read: false)
  end

  # Все приглашённые соискатели
  def invited
    render json: Apply.where(invited: true)
  end

  # Все отклонённые отклики
  def rejected
    render json: Apply.where(read: true, invited: false)
  end

  # Прочтение отклика компанией
  def mark_read
    if @apply.update(read: true)
      render json: @apply
    else
      render json: {
        errors: @apply.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Приглашение соискателя
  def invite
    if @apply.update(read: true, invited: true)
      render json: @apply
    else
      render json: {
        errors: @apply.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Отклонение отклика
  def reject
    if @apply.update(read: true, invited: false)
      render json: @apply
    else
      render json: {
        errors: @apply.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  # Поиск отклика
  def set_apply
    @apply = Apply.find(params[:id])
  end

  # Разрешённые параметры отклика
  def apply_params
    params.permit(:job_id, :geek_id, :read, :invited)
  end

end