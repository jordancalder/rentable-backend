# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

properties = []

30.times do
  property = Property.find_or_create_by!(
    name: Faker::Company.name + " " + ["Apartments", "Towers", "Condominiums", "Residences", "Estates", "Villas", "Plaza", "Commons", "Heights", "Manor"].sample
  ) do |p|
    p.address = Faker::Address.full_address
    p.year_built = rand(2010..2023)
    p.website_url = Faker::Internet.url
  end
  properties << property
end

properties_with_units = properties.sample(rand(10..20))

properties_with_units.each do |property|
  unit_count = rand(2..8)
  unit_count.times do |index|
    Unit.find_or_create_by!(
      property: property,
      unit_name: "#{index + 1}"
    ) do |unit|
      unit.bedroom_count = rand(1..4)
      unit.bathroom_count = rand(1..3)
      unit.unit_size = rand(500..2500)
    end
  end
end
