class ChangeBookingIdToReferenceInPassengers < ActiveRecord::Migration[8.0]
  def change
    remove_column :passengers, :booking_id, :string
    add_reference :passengers, :booking, null: false, foreign_key: true
  end
end
