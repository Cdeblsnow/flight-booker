class FixFlightIdInBookings < ActiveRecord::Migration[8.0]
  def change
    remove_column :bookings, :flight_id, :string

    add_reference :bookings, :flight, null: false, foreign_key: true
  end
end
