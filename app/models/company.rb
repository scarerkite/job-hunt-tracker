class Company < ApplicationRecord
  validates_presence_of(:name, :website, :careers_url)
  validates :careers_url, format: { with: URI.regexp(%w[http https]), message: "must be a valid URL" }, allow_blank: true
  validates :website, format: { with: URI.regexp(%w[http https]), message: "must be a valid URL" }, allow_blank: true
  validates :glassdoor_rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true

  enum :remote, [ :fully_remote, :remote_option, :hybrid, :office ]

  scope :sorted_for_list, -> { order(favourite: :desc, last_checked_at: :asc) }
end
