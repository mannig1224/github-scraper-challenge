# app/models/repository.rb
class Repository < ActiveRecord::Base
  validates :github_id, :name, :html_url, presence: true
end
