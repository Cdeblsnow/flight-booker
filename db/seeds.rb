# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Airport.create(code: "DAB")
Airport.create(code: "FLL")
Airport.create(code: "RSW")
Airport.create(code: "JAX")
Airport.create(code: "EYW")
Airport.create(code: "BUR")
Airport.create(code: "FAT")
Airport.create(code: "LGB")
Airport.create(code: "LAX")
Airport.create(code: "OAK")
Flight.create(departure_airport_id: 1, arrival_airport_id: 10, flight_date: "2025/12/01",
flight_time: "11:00:00")
Flight.create(departure_airport_id: 5, arrival_airport_id: 1, flight_date: "2025/12/01",
flight_time: "13:30:00")
Flight.create(departure_airport_id: 6, arrival_airport_id: 2, flight_date: "2025/12/01",
flight_time: "11:00:00")
Flight.create(departure_airport_id: 1, arrival_airport_id: 10, flight_date: "2025/12/01",
flight_time: "14:00:00")
Flight.create(departure_airport_id: 3, arrival_airport_id: 8, flight_date: "2025/12/01",
flight_time: "10:00:00")
