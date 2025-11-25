class BookingsController < ApplicationController
  before_action :flight_info, only: [ :new ]
  before_action :ticket_generator, only: [ :new ]
  accepts_nested_attributes_for :user
  def new
    @booking = Booking.new
    @booking.flight_id = parsed_params.first
    @booking.number_of_passengers = parsed_params[1].to_i
  end

  def create
    # info has to be submitted as an array of hashes
    # check fields_for
    # add ticket column to user and booking
  end

  private
  def booking_params
    params.require(:booking).permit(:selected_flight)
  end

  def parsed_params
    @ids = JSON.parse(booking_params[:selected_flight])
  end

  def flight_info
    id = parsed_params.first
    @flight = Flight.find(id)
    @departure = @flight.departure_airport.code
    @arrival = @flight.arrival_airport.code
    @date = @flight.flight_date
    @time = @flight.flight_time
    @flight_time = @flight.flight_duration
  end

  def ticket_generator
    @ticket = (0...8).map { (65 + rand(26)).chr }.join
  end
end
