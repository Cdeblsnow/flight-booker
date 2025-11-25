class AddBookingIdToPassenger < ActiveRecord::Migration[8.0]
  def change
    add_column :passengers, :booking_id, :string, null: false
  end
end
