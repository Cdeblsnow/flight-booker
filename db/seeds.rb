# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or create!d alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create!_by!(name: genre_name)
#   end
Airport.create!(code: "DAB")
Airport.create!(code: "FLL")
Airport.create!(code: "RSW")
Airport.create!(code: "JAX")
Airport.create!(code: "EYW")
Airport.create!(code: "BUR")
Airport.create!(code: "FAT")
Airport.create!(code: "LGB")
Airport.create!(code: "LAX")
Airport.create!(code: "OAK")
Flight.create!(departure_airport_id: Airport.find_by(code: "DAB").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/01",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "FLL").id,
arrival_airport_id: Airport.find_by(code: "RSW").id, flight_date: "2025/12/01",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "FAT").id,
arrival_airport_id: Airport.find_by(code: "FLL").id, flight_date: "2025/12/01",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "EYW").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/01",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "RSW").id,
arrival_airport_id: Airport.find_by(code: "FAT").id, flight_date: "2025/12/01",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "LAX").id,
arrival_airport_id: Airport.find_by(code: "BUR").id, flight_date: "2025/12/25",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "JAX").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/30",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "EYW").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/20",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "BUR").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/25",
flight_time: "11:00:00", flight_duration: "2h")
Flight.create!(departure_airport_id: Airport.find_by(code: "DAB").id,
arrival_airport_id: Airport.find_by(code: "OAK").id, flight_date: "2025/12/30",
flight_time: "11:00:00", flight_duration: "2h")
