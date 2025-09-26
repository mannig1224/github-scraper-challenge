class User < ActiveRecord::Base
  has_many :pull_requests, foreign_key: "author", primary_key: "login"
  has_many :reviews, foreign_key: "author", primary_key: "login"

  validates :github_id, :login, presence: true
end
