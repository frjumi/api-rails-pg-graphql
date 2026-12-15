class Api::V1::CompaniesController < ApplicationController

  before_action :set_company, only: [:show, :update]
  before_action :set_company_for_deletion,
                only: [:destroy, :mark_deleted, :restore]

  # Получение всех активных компаний
  def index
    @companies = Company.where(deleted: false)

    if params[:name].present?
      @companies = @companies.where(
        "name ILIKE ?", "%#{params[:name]}%"
      )
    end

    if params[:location].present?
      @companies = @companies.where(
        "location ILIKE ?", "%#{params[:location]}%"
      )
    end

    render json: { companies: @companies },
           except: [:created_at, :updated_at]
  end

  # Получение одной компании
  def show
    render json: @company
  end

  # Создание компании
  def create
    @company = Company.new(company_params)

    if @company.save
      render json: @company, status: :created
    else
      render json: {
        errors: @company.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # Редактирование компании
  def update
    if @company.update(company_params)
      render json: @company
    else
      render json: {
        errors: @company.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  # DELETE: логическое удаление
  def destroy
    perform_soft_delete
  end

  # PUT: специальный маршрут логического удаления
  def mark_deleted
    perform_soft_delete
  end

  # Восстановление логически удалённой компании
  def restore
    if @company.deleted?
      if @company.update(deleted: false)
        render json: {
          restored_company: @company.as_json(
            only: [:id, :name, :location, :deleted]
          ),
          code: 200,
          status: :success
        }
      else
        render json: {
          errors: @company.errors.full_messages
        }, status: :unprocessable_entity
      end
    else
      render json: {
        message: 'Company is not deleted',
        status: :not_modified
      }
    end
  end

  private

  # Поиск активной компании
  def set_company
    @company = Company.find_by!(
      id: params[:id],
      deleted: false
    )
  end

  # Поиск компании, включая уже удалённые
  def set_company_for_deletion
    @company = Company.find(params[:id])
  end

  # Разрешённые параметры
  def company_params
    params.permit(:name, :location)
  end

  # Общая логика логического удаления
  def perform_soft_delete
    if @company.deleted?
      render json: {
        deleted_company: [],
        deleted_already: :not_modified
      }
    elsif @company.delete_company
      render json: {
        deleted_company: @company,
        code: 200,
        status: :success
      }, except: [:created_at, :updated_at]
    else
      render json: {
        errors: @company.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

end