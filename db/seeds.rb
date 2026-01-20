# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).

require 'open-uri'

ActiveRecord::Base.transaction do
  User.destroy_all
  Listing.destroy_all
  Review.destroy_all

  ###################################
  # Users
  ###################################
  User.create!(
    firstname: 'Kenneth',
    username: 'mrkchoi',
    email: 'mrkchoi@gmail.com',
    bio: 'Easy going SF-based software engineer. Loves learning & exploring new cutures through food. Has traveled to 26 countries and counting. Looking forward to the next adventure!',
    joined_date: 'Thu, 12 Apr 2018',
    password: 'password'
  )

  User.create!(
    firstname: 'Kenneth',
    username: 'kennethichoi',
    email: 'kennethichoi@gmail.com',
    bio: 'Easy going SF-based software engineer. Loves learning & exploring new cutures through food. Has traveled to 26 countries and counting. Looking forward to the next adventure!',
    joined_date: 'Thu, 12 Apr 2016',
    password: 'password'
  )

  # Guest user
  User.create!(
    firstname: 'Guest',
    username: 'guestuser',
    email: 'guest@guest.com',
    bio: 'Guest User is a SF-based software engineer who loves to travel. Currently at 26 countries and counting! Hobbies include meeting new people and exploring different cultures through food. Looking forward to crossing paths in the coming future! ...',
    joined_date: 'Tue, 19 Feb 2019',
    password: 'password'
  )

  # Demo user for easy login
  User.create!(
    firstname: 'Demo',
    username: 'demo',
    email: 'demo@demo.com',
    bio: 'Demo user account for testing purposes.',
    joined_date: Date.today.to_s,
    password: 'password'
  )

  # Other users
  User.create!(
    firstname: 'Jason',
    username: 'geneva12',
    email: 'jason@example.com',
    bio: 'Hi, Iʼm Jason. Easy going world traveller, formerly living in Geneva and London, now returned to California.',
    joined_date: '2019-01-07',
    password: 'password'
  )

  User.create!(
    firstname: 'Tyler',
    username: 'tytytyler',
    email: 'tyler@example.com',
    bio: "Hi, I'm Tyler! I've lived in SF for over 12 years, and have traveled to over 40 countries for work assignments and for fun.",
    joined_date: '2011-07-11',
    password: 'password'
  )

  User.create!(
    firstname: 'Joshua',
    username: 'joshjosh',
    email: 'joshua@example.com',
    bio: "Hi, Iʼm Joshua! Hello! I am a theatre artist and teacher who recently moved to San Francisco with my wife.",
    joined_date: '2016-05-03',
    password: 'password'
  )

  User.create!(
    firstname: 'David',
    username: 'thedavid23',
    email: 'david@example.com',
    bio: "Hi, Iʼm David! San Francisco native, runner, biker, museum nerd. :)",
    joined_date: '2012-11-27',
    password: 'password'
  )

  User.create!(
    firstname: 'Carrie',
    username: 'especialcarrie',
    email: 'carrie@example.com',
    bio: "Hi, Iʼm Carrie! Originally from Colorado, I've lived in San Francisco for the better part of 25 years and still absolutely love it.",
    joined_date: '2011-11-01',
    password: 'password'
  )

  User.create!(
    firstname: 'Matt & Jeff',
    username: 'matt_jeffy',
    email: 'mattjeff@example.com',
    bio: "Hi, We're Matt And Jeff! We've lived in San Francisco for over 35 years so we know it well and love to share our knowledge about The City with our guests.",
    joined_date: '2015-01-04',
    password: 'password'
  )

  puts "Created #{User.count} users"

  ###################################
  # Listings
  ###################################

  num_hosts = User.count

  # Listing 1 
  Listing.create!(
    title: "Downtown SF Studio Apartment Near Civic Center",
    description: "Explore the heart of San Francisco from this designer studio. Unwind in this boutique, open-concept space with carefully selected decor or gaze out across the city from the rooftop terrace with 360-degree views, a BBQ, and a seating area.",
    num_guests: 3,
    num_rooms: 1,
    num_beds: 1,
    num_baths: 1,
    listing_type: "studio",
    price: 150,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "The building is located in the Civic Center area, in the middle of town, and is equal distance to all of the nightlife options and places of interest.",
    lat: 37.7856652,
    long: -122.4070889,
    host_id: User.all.sample.id
  )

  # Listing 2
  Listing.create!(
    title: "Explore Valencia Street from a Room in a Serene Condo",
    description: "Relax in a beautiful, bright room in chic and calm condo in the vibrant Mission District, and explore local restaurant scene. Room has its own TV with Netflix and Hulu, and has an adjacent private bathroom just for guests.",
    num_guests: 2,
    num_rooms: 1,
    num_beds: 1,
    num_baths: 1,
    listing_type: "private bedroom",
    price: 140,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "Condo is steps away from some of the most popular restaurants, shops, a supermarket, & public transportation.",
    lat: 37.76016,
    long: -122.41929,
    host_id: User.all.sample.id
  )

  # Listing 3
  Listing.create!(
    title: "Amazing Location with Breathtaking Bay Views",
    description: "Enjoy 180° Bay views in the sunny living room at this hidden oasis in the heart of the city. Listen for foghorns, sea lions, and the clang of nearby cable cars.",
    num_guests: 4,
    num_rooms: 2,
    num_beds: 2,
    num_baths: 2,
    listing_type: "whole apartment",
    price: 185,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "Nestled in North Beach, this is the place to be. Voted one of the country's Top 10 neighborhoods.",
    lat: 37.7982,
    long: -122.41183,
    host_id: User.all.sample.id
  )

  # Listing 4
  Listing.create!(
    title: "Contemporary Apartment in Potrero Hill",
    description: "Enjoy stunning views of the city at this renovated hilltop hideaway in one of San Francisco's sunniest neighborhoods.",
    num_guests: 3,
    num_rooms: 1,
    num_beds: 1,
    num_baths: 3,
    listing_type: "whole apartment",
    price: 225,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "Experience authentic San Francisco in Potrero Hill.",
    lat: 37.75308,
    long: -122.40149,
    host_id: User.all.sample.id
  )

  # Listing 5
  Listing.create!(
    title: "Stretch out in This Modern San Francisco Loft",
    description: "Relax in this authentic and thoughtfully decorated loft. The vibrant, open living room boasts 16-foot ceilings and sprawling windows letting in natural light.",
    num_guests: 4,
    num_rooms: 2,
    num_beds: 2,
    num_baths: 2,
    listing_type: "whole apartment",
    price: 205,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "The loft is located within walking distance to downtown and the Moscone center—SOMA has a walk score of 97!",
    lat: 37.77687,
    long: -122.40916,
    host_id: User.all.sample.id
  )

  # Listing 6
  Listing.create!(
    title: "Fourth of July Penthouse with Views near Fisherman's Wharf",
    description: "Enjoy close-up views of iconic landmarks from all living areas or have a family BBQ on the deck and admire the Golden Gate Bridge from there.",
    num_guests: 6,
    num_rooms: 2,
    num_beds: 3,
    num_baths: 3,
    listing_type: "whole house",
    price: 799,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "The house is located in North Beach/Telegraph Hill. It is perfectly centered between Pier 39, Fisherman's Wharf and North Beach.",
    lat: 37.80264,
    long: -122.41046,
    host_id: User.all.sample.id
  )

  # Listing 7
  Listing.create!(
    title: "Indulge in a Designer Victorian in Pacific Heights",
    description: "Unwind in contemporary luxury in this spectacular 1900s Victorian home. The space offers the utmost privacy and instills a sense of peace and belonging.",
    num_guests: 6,
    num_rooms: 3,
    num_beds: 4,
    num_baths: 3,
    listing_type: "whole house",
    price: 800,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "Regal mansions and prestigious buildings are the essence of Pacific Heights.",
    lat: 37.789,
    long: -122.43939,
    host_id: User.all.sample.id
  )

  # Listing 8
  Listing.create!(
    title: "Stunning Family-Friendly House with Views in Noe Valley",
    description: "Wake up in a bright bedroom and admire a postcard view of hillside houses from the window. This colorful, art-filled home is made for entertaining.",
    num_guests: 8,
    num_rooms: 3,
    num_beds: 4,
    num_baths: 3,
    listing_type: "whole house",
    price: 945,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "San Francisco, California, United States",
    location_description: "Noe Valley is quaint and perfectly situated. Everything needed can be found within five blocks.",
    lat: 37.75016,
    long: -122.43815,
    host_id: User.all.sample.id
  )

  # Listing 9 - New York
  Listing.create!(
    title: "Modern Manhattan Apartment with City Views",
    description: "Experience the best of NYC from this stylish Manhattan apartment. Floor-to-ceiling windows offer stunning views of the iconic skyline.",
    num_guests: 4,
    num_rooms: 2,
    num_beds: 2,
    num_baths: 1,
    listing_type: "whole apartment",
    price: 275,
    self_check_in: true,
    parking: false,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "New York, New York, United States",
    location_description: "Located in the heart of Manhattan, walking distance to Times Square and Central Park.",
    lat: 40.7580,
    long: -73.9855,
    host_id: User.all.sample.id
  )

  # Listing 10 - New York Brooklyn
  Listing.create!(
    title: "Cozy Brooklyn Brownstone Near Prospect Park",
    description: "Stay in a classic Brooklyn brownstone with original details and modern amenities. Perfect for exploring the vibrant neighborhood.",
    num_guests: 6,
    num_rooms: 3,
    num_beds: 3,
    num_baths: 2,
    listing_type: "whole house",
    price: 350,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Brooklyn, New York, United States",
    location_description: "Steps from Prospect Park and surrounded by excellent restaurants and cafes.",
    lat: 40.6782,
    long: -73.9442,
    host_id: User.all.sample.id
  )

  # Listing 11 - Los Angeles
  Listing.create!(
    title: "Hollywood Hills Retreat with Pool",
    description: "Live like a star in this stunning Hollywood Hills home. Enjoy panoramic views, a private pool, and easy access to LA attractions.",
    num_guests: 8,
    num_rooms: 4,
    num_beds: 4,
    num_baths: 3,
    listing_type: "whole house",
    price: 650,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Los Angeles, California, United States",
    location_description: "Nestled in the Hollywood Hills with breathtaking city views.",
    lat: 34.1341,
    long: -118.3215,
    host_id: User.all.sample.id
  )

  # Listing 12 - Los Angeles Beach
  Listing.create!(
    title: "Santa Monica Beach House Steps from the Ocean",
    description: "Wake up to ocean views in this beautiful beach house. Walk to the famous Santa Monica Pier and enjoy the California sunshine.",
    num_guests: 6,
    num_rooms: 3,
    num_beds: 3,
    num_baths: 2,
    listing_type: "whole house",
    price: 495,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Santa Monica, California, United States",
    location_description: "Just steps from the beach and the famous Santa Monica Pier.",
    lat: 34.0195,
    long: -118.4912,
    host_id: User.all.sample.id
  )

  # Listing 13 - Chicago
  Listing.create!(
    title: "Stylish Chicago Loft in River North",
    description: "Experience Chicago's vibrant River North neighborhood from this industrial-chic loft. High ceilings, exposed brick, and modern amenities.",
    num_guests: 4,
    num_rooms: 2,
    num_beds: 2,
    num_baths: 2,
    listing_type: "whole apartment",
    price: 220,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Chicago, Illinois, United States",
    location_description: "In the heart of River North, surrounded by galleries, restaurants, and nightlife.",
    lat: 41.8925,
    long: -87.6324,
    host_id: User.all.sample.id
  )

  # Listing 14 - Miami
  Listing.create!(
    title: "South Beach Art Deco Gem",
    description: "Stay in a beautifully restored Art Deco building in the heart of South Beach. Steps from the beach and Ocean Drive.",
    num_guests: 4,
    num_rooms: 2,
    num_beds: 2,
    num_baths: 1,
    listing_type: "whole apartment",
    price: 285,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Miami Beach, Florida, United States",
    location_description: "Located on iconic Ocean Drive in the Art Deco Historic District.",
    lat: 25.7825,
    long: -80.1340,
    host_id: User.all.sample.id
  )

  # Listing 15 - Seattle
  Listing.create!(
    title: "Capitol Hill Craftsman with City Views",
    description: "Charming craftsman home in Seattle's vibrant Capitol Hill neighborhood. Walk to restaurants, bars, and parks.",
    num_guests: 6,
    num_rooms: 3,
    num_beds: 3,
    num_baths: 2,
    listing_type: "whole house",
    price: 275,
    self_check_in: true,
    parking: true,
    kitchen: true,
    washer: true,
    dryer: true,
    dishwasher: true,
    wifi: true,
    tv: true,
    bathroom_essentials: true,
    bedroom_comforts: true,
    coffee_maker: true,
    hair_dryer: true,
    location: "Seattle, Washington, United States",
    location_description: "In the heart of Capitol Hill, Seattle's most walkable neighborhood.",
    lat: 47.6253,
    long: -122.3222,
    host_id: User.all.sample.id
  )

  puts "Created #{Listing.count} listings"

  ###################################
  # Reviews
  ###################################

  reviews_text = [
    "We loved staying here! It was clean and comfortable. Would definitely stay there again!",
    "Nice AirBnB that is close to everything! This place was modern and well equipped.",
    "Excellent place to stay. Room has everything you need. I really want to stay longer, next time.",
    "Loved everything about this space. Super private. Very cozy and comfortable. Has everything you need.",
    "What a beautiful, minimalist place. I was so impressed with all the small, thoughtful touches!",
    "Great experience! The place had everything you could think of. A lot of thoughtful touches.",
    "The studio is perfect! We felt totally at home. We appreciated all of the little touches.",
    "Amazing space and so clean!",
    "Nice location. Lots of interesting restaurants in the neighborhood!",
    "Comfortable, modern, quiet - safe neighborhood - highly recommended!",
    "This place is such a gem! The neighborhood is so laid back with great coffee, food, and shopping.",
    "Fantastic place. Will stay here again. 5 star stay!",
    "Very Quiet. Nice size bathroom. Easy in & out.",
    "Friendly, comfortable, fresh and stylish renovations, modern but cozy.",
    "This place was amazing. The attention to detail was incredible.",
    "Everything was so clean and crisp! The amenities were great.",
    "Wonderful apartment! Highly recommend!",
    "Clean, stylish, comfortable space. Would definitely stay again.",
    "What a gorgeous place. Walking distance to everything you want.",
    "The space is clean, bright, and well appointed."
  ]

  num_users = User.count
  num_listings = Listing.count

  # Create reviews for each listing
  Listing.all.each do |listing|
    rand(3..8).times do
      Review.create!(
        review: reviews_text.sample,
        user_id: User.all.sample.id,
        listing_id: listing.id,
        rating: rand(4..5),
        accuracy: rand(4..5),
        communication: rand(4..5),
        cleanliness: rand(4..5),
        location: rand(4..5),
        check_in: rand(4..5),
        value: rand(4..5)
      )
    end
  end

  puts "Created #{Review.count} reviews"
  puts ""
  puts "Seeding complete!"
  puts "Demo login credentials: username: 'demo', password: 'password'"
  puts "Guest login credentials: username: 'guestuser', password: 'password'"
end
