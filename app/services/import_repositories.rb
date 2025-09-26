# app/services/import_repositories.rb
require_relative "github_client"

class ImportRepositories
  def self.run
    puts "Fetching repositories for vercel..."

    repos = GitHubClient.with_retry do |client|
      client.org_repos("vercel", type: "public")
    end

    repos.each do |repo|
      Repository.find_or_create_by!(github_id: repo.id) do |r|
        r.name     = repo.name
        r.html_url = repo.html_url
        r.private  = repo.private
        r.archived = repo.archived
      end
    end
  end
end
