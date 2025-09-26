
class PullRequest < ActiveRecord::Base
  belongs_to :repository
  has_many :reviews

  validates :github_id, :number, :title, presence: true
end
