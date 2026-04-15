require "aws-record"

class Song
  include Aws::Record
  include ActiveModel::Validations

  set_table_name "song"

  string_attr     :id,      hash_key: true
  string_attr     :title
  string_attr     :artist
  string_attr     :year
  string_attr     :album
  string_attr     :img_url
  epoch_time_attr :created_at
  epoch_time_attr :updated_at

  validates :title,  presence: true
  validates :artist, presence: true
  validates :year,   presence: true

  global_secondary_index(
    :artist_index,
    hash_key: :artist,
    projection: { projection_type: "ALL" },
    provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
  )

  def self.all_songs
    scan.to_a
  end

  def self.find_by_artist(artist)
    query(
      index_name: "artist_index",
      key_condition_expression: "#a = :artist",
      expression_attribute_names: { "#a" => "artist" },
      expression_attribute_values: { ":artist" => artist }
    ).to_a
  end
  def self.search(query)
    all_songs.select do |s|
      s.title.downcase.include?(query.downcase) ||
      s.artist.downcase.include?(query.downcase)
    end
  end
end
