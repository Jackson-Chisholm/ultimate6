class Customer < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  has_one_attached :avatar

  def self.ransackable_attributes(auth_object = nil)
    ["created_at", "email", "email_addr", "encrypted_password", "id", "id_value", "name", "notes", "phone", "remember_created_at", "reset_password_sent_at", "reset_password_token", "updated_at"]
  end

  validates :name, :phone, presence: true
end
