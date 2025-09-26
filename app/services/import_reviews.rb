# app/services/import_reviews.rb
require_relative "github_client"

class ImportReviews
  def self.run
    PullRequest.find_each do |pr|
      full_name = "vercel/#{pr.repository.name}"

      puts "Fetching reviews for #{full_name}##{pr.number}..."

      reviews = GitHubClient.with_retry do |client|
        client.pull_request_reviews(full_name, pr.number)
      end

      reviews.each do |review|
        Review.find_or_create_by!(github_id: review.id) do |r|
          r.pull_request = pr
          r.author       = review.user&.login
          r.state        = review.state
          r.submitted_at = review.submitted_at
        end
      end
    end
  end
end
