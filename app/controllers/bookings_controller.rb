class BookingsController < ApplicationController
  before_action :flight_info, only: [ :new ]
  before_action :ticket_generator, only: [ :new ]

  def new
    @booking = Booking.new
    @booking.flight_id = parsed_params.first
    @booking.number_of_passengers = parsed_params[1]
    parsed_params[1].to_i.times { @booking.passengers.build }
  end

  def show
    @booking = Booking.find(params[:id])
    @flight = Flight.find(@booking.flight_id)
  end

  def create
    @booking = Booking.new(
      flight_id: booking_params[:flight_id],
      number_of_passengers: booking_params[:passenger_number],
      ticket: booking_params[:ticket]
    )

    if @booking.save
      @booking.successful_booked(array_of_hash, @booking.id)
      redirect_to @booking
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
  def selected_flight_params
    params.require(:booking).permit(:selected_flight)
  end

  def booking_params
    params.require(:booking).permit(:flight_id,
    :passenger_number,
    :ticket,
    passengers_attributes: [ :name, :email, :ticket ]
     )
  end

  def parsed_params
    @ids = JSON.parse(selected_flight_params[:selected_flight])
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

  def array_of_hash
    @hash = booking_params[:passengers_attributes].to_h
  end
end
