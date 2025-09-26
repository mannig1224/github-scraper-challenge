# app/services/import_users.rb
require_relative "github_client"

class ImportUsers
  def self.run
    logins = (PullRequest.distinct.pluck(:author) + Review.distinct.pluck(:author)).compact.uniq

    logins.each do |login|
      puts "Fetching user #{login}..."

      user = GitHubClient.with_retry do |client|
        client.user(login)
      end

      User.find_or_create_by!(github_id: user.id) do |u|
        u.login    = user.login
        u.html_url = user.html_url
      end
    end
  end
end
