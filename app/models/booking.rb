class Booking < ApplicationRecord
  has_many :passenger
  has_many :flights
  accepts_nested_attributes_for :passenger

  def successful_booked(passengers)
    ActiveRecord::Base.transaction do
      passengers.each do |p|
        User.create!(name: p[:name], email: p[:email], ticket: p[:ticket])
      end
    end
  end
end
