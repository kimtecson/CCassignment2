require "aws-record"

class User
  include Aws::Record
  include ActiveModel::Validations

  validates :email,    presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :username, presence: true, length: { minimum: 2, maximum: 30 }
  validates :password_digest, presence: true

  set_table_name "users"

  string_attr     :id,              hash_key: true
  string_attr     :email
  string_attr     :username
  string_attr     :password_digest
  epoch_time_attr :created_at
  epoch_time_attr :updated_at

  global_secondary_index(
    :email_index,
    hash_key: :email,
    projection: { projection_type: "ALL" },
    provisioned_throughput: { read_capacity_units: 5, write_capacity_units: 5 }
  )

  def self.find_by_email(email)
    query(
      index_name: "email_index",
      key_condition_expression: "#e = :email",
      expression_attribute_names: { "#e" => "email" },
      expression_attribute_values: { ":email" => email }
    ).first
  end

  def password=(new_password)
    self.password_digest = BCrypt::Password.create(new_password)
  end

  def authenticate(plain_password)
    BCrypt::Password.new(password_digest) == plain_password
  end
end
