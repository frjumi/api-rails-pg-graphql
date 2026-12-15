class AddDeletedToCompanies < ActiveRecord::Migration[7.1]
  def change
    add_column :companies, :deleted, :boolean,
               default: false, null: false
  end
end