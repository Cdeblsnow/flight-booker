class Booking < ApplicationRecord
  has_many :passengers
  has_many :flights
  accepts_nested_attributes_for :passengers

  def successful_booked(passengers, booking_id)
    ActiveRecord::Base.transaction do
      p passengers
      passengers.each do |k, v|
        Passenger.create!(name: v[:name], email: v[:email], ticket: v[:ticket], booking_id: booking_id)
      end
    end
  end
end
