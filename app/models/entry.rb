class Entry < ApplicationRecord
  belongs_to :user
  validates :name, :username, :password, presence: true
  validate :valide_url_format

  encrypts :password
  encrypts :username, deterministic: true

  private
  def valide_url_format
    unless url.include?("http://" || "https://" )
      errors.add(:url, "must start with http:// or https://")
    end
  end
end
