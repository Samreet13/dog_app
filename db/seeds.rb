require 'open-uri'
require 'json'

puts "Loading categories..."

categories = ["Small", "Medium", "Large"]

categories.each do |cat|
  Category.find_or_create_by!(name: cat)
end

puts "Loading dog breeds..."

url = "https://dog.ceo/api/breeds/list/all"
data = JSON.parse(URI.open(url).read)

data["message"].each do |breed_name, sub_breeds|
  category = Category.order("RANDOM()").first

  breed = Breed.create!(
    name: breed_name,
    category: category
  )

  # Fetch one random image for each breed
  image_url = "https://dog.ceo/api/breed/#{breed_name}/images/random"
  image_data = JSON.parse(URI.open(image_url).read)

  if image_data["status"] == "success"
    breed.images.create!(url: image_data["message"])
  end
end

puts "Dog data loaded successfully!"