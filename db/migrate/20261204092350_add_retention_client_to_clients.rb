class AddRetentionClientToClients < ActiveRecord::Migration[8.1]
  def change
    add_column :clients, :retention_client, :boolean, default: false, null: false
    add_index :clients, :retention_client
  end
end
