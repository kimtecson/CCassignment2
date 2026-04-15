namespace :dynamo do
  desc "Create all DynamoDB tables"
  task create_tables: :environment do
    client = Aws::DynamoDB::Client.new

    client.create_table(
      table_name: "users",
      attribute_definitions: [
        { attribute_name: "id",    attribute_type: "S" },
        { attribute_name: "email", attribute_type: "S" }
      ],
      key_schema: [
        { attribute_name: "id", key_type: "HASH" }
      ],
      global_secondary_indexes: [
        {
          index_name: "email_index",
          key_schema: [{ attribute_name: "email", key_type: "HASH" }],
          projection: { projection_type: "ALL" },
          provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
        }
      ],
      provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
    )
    puts "✅ users table created"
  rescue Aws::DynamoDB::Errors::ResourceInUseException
    puts "⚠️  users table already exists"
  end
  desc "Create songs table"
  task create_songs: :environment do
    client = Aws::DynamoDB::Client.new
    client.create_table(
      table_name: "song",
      attribute_definitions: [
        { attribute_name: "id",    attribute_type: "S" },
        { attribute_name: "artist", attribute_type: "S" }
      ],
      key_schema: [
        { attribute_name: "id", key_type: "HASH" }
      ],
      global_secondary_indexes: [
        {
          index_name: "artist_index",
          key_schema: [{ attribute_name: "artist", key_type: "HASH" }],
          projection: { projection_type: "ALL" },
          provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
        }
      ],
      provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
    )
    puts "✅ songs table created"
  rescue Aws::DynamoDB::Errors::ResourceInUseException
    puts "⚠️  songs table already exists"
  end


  desc "Seed song table from JSON"
  task seed_music: :environment do
    require "json"

    file = File.read(Rails.root.join("db", "seeds", "2026a2_songs.json"))
    songs = JSON.parse(file)["songs"]

    songs.each do |song|
      s = Song.new(
        id:      SecureRandom.uuid,
        title:   song["title"],
        artist:  song["artist"],
        year:    song["year"],
        album:   song["album"],
        img_url: song["img_url"]
      )
      s.save!
      puts "✅ Seeded: #{song['title']} - #{song['artist']}"
    end

    puts "\n✅ Done seeding music table"
  end


  desc "Create all tables"
  task create_all: [:create_users, :create_songs]
end
