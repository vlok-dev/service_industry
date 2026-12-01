class AddServiceMileageToVehicles < ActiveRecord::Migration[8.1]
  def change
    add_column :vehicles, :service_mileage, :integer
  end
end
