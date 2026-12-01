class ChangeVehicleMileageFieldsToString < ActiveRecord::Migration[8.1]
  def change
    change_column :vehicles, :current_mileage, :string
    change_column :vehicles, :service_mileage, :string
    change_column :vehicles, :next_service_due_date, :string
  end
end
