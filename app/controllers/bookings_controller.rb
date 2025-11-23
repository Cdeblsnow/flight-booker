class BookingsController < ApplicationController
  def new
    @booking = Booking.new
    @booking.flight_id = parsed_params[:selected_flight][0]
    @booking.number_of_passengers = parsed_params[:selected_flight][1]
  end

  private
  def booking_params
    params.require(:booking).permit(:selected_flight)
  end

  def parsed_params
    @ids = JSON.parser(booking_params[:selected_flight])
  end
end
