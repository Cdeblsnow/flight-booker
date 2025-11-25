class AddTicketToPassenger < ActiveRecord::Migration[8.0]
  def change
    add_column :passengers, :ticket, :string
  end
end
