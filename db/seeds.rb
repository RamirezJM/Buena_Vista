# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faker"

puts "Limpiando datos previos..."
Apartment.destroy_all
BuildingAmenity.destroy_all
Building.destroy_all
Amenity.destroy_all
Comuna.destroy_all
User.destroy_all

puts "Creando usuarios (2 admins, 3 vendedores)..."
2.times do |i|
  User.create!(
    email: "admin#{i + 1}@buenavista.cl",
    password: "Password123!",
    password_confirmation: "Password123!",
    role: :admin
  )
end

3.times do |i|
  User.create!(
    email: "vendedor#{i + 1}@buenavista.cl",
    password: "Password123!",
    password_confirmation: "Password123!",
    role: :seller
  )
end

puts "Creando comunas y servicios..."
comuna_names = [ "Providencia", "Las Condes", "Ñuñoa", "Vitacura", "Santiago Centro", "La Reina" ]
comunas = comuna_names.map { |name| Comuna.create!(name: name) }

amenity_names = [
  "Piscina",
  "Quincho",
  "Gimnasio",
  "Áreas verdes",
  "Juegos infantiles",
  "Estacionamientos",
  "Pet friendly"
]
amenities = amenity_names.map { |name| Amenity.create!(name: name) }

puts "Creando 10 edificios..."
buildings = 10.times.map do |i|
  building = Building.create!(
    name: "Edificio #{Faker::Address.community} #{i + 1}",
    address: "#{Faker::Address.street_name} #{rand(100..4500)}",
    comuna: comunas.sample
  )
  building.amenities << amenities.sample(rand(3..6))
  building
end

puts "Creando 30 departamentos (3 por edificio)..."
buildings.each do |building|
  3.times do |idx|
    number = ((idx + 1) * 100 + rand(1..12)).to_s
    operation = [ :rent, :sale ].sample
    price = operation == :rent ? rand(450_000..1_200_000) : rand(2_500..8_500)

    Apartment.create!(
      building: building,
      number: number,
      operation_type: operation,
      status: [ :available, :available, :rented, :sold ].sample,
      price: price,
      bedrooms: rand(1..4),
      bathrooms: rand(1..3)
    )
  end
end

puts "Seeds completados: #{User.count} usuarios, #{Comuna.count} comunas, #{Building.count} edificios, #{Apartment.count} departamentos."
