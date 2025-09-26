# app/models/review.rb
class Review < ActiveRecord::Base
  belongs_to :pull_request

  validates :github_id, presence: true
end
