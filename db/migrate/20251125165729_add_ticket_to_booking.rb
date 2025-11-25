class AddTicketToBooking < ActiveRecord::Migration[8.0]
  def change
    add_column :bookings, :ticket, :string, null: false, default: ""
  end
end
