class FlightsController < ApplicationController
  before_action :form_variables, only: [ :index, :search ]
  def index
    @flight= Flight.all
  end

  def new
    @flight= Flight.new
  end

  def search
    @booking = Booking.new
    @passengers = flight_params[:passenger_number]
    @flights = Flight.where(departure_airport_id: flight_params[:flight_departure_id]).where(
      arrival_airport_id: flight_params[:flight_arriving_id]).where(
      flight_date: flight_params[:flight_date])
      if @flights.exists?
        flash.now[:notice] = "Perfect match found"
      else
        @flights = Flight.where(
        flight_date: flight_params[:flight_date])
        flash.now[:notice] = "No perfect match found"
      end

      render :index
  end

  private
  def flight_params
    params.require(:flight).permit(:flight_departure_id, :flight_arriving_id,
  :passenger_number).merge(flight_date: params[:flight_date])
  end

  def form_variables
    @airport_options =Airport.all.map { |u| [ u.code, u.id ] }
    @number_of_passengers = [ 1, 2, 3, 4 ]
    @flight_dates = Flight.distinct.pluck(:flight_date)
    @flight= Flight.new
  end
end
