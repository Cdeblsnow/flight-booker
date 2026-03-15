class PassengerMailer < ApplicationMailer
  default from: "notifications@example.com"

  def booked_email
    @passenger = params[:passenger]
    @booking = params[:booking]
    @departure = @booking.flight.departure_airport.code
    @arrival = @booking.flight.arrival_airport.code
    @date = @booking.flight.flight_date
    @time = @booking.flight.flight_time
    @flight_time = @booking.flight.flight_duration
    @ticket = @booking.ticket
    mail(to: @passenger.email, subject: "Booking information")
  end
end
