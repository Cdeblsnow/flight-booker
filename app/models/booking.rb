class Booking < ApplicationRecord
  belongs_to :passenger
  has_many :flights

  def successful_booked(passengers)
    ActiveRecord::Base.transaction do
      passengers.each do |p|
        User.create!(name: p[:name], email: p[:email], ticket: p[:ticket])
      end
    end
  end
end
