# app/services/import_pull_requests.rb
require_relative "github_client"

class ImportPullRequests
  def self.run
    Repository.find_each do |repo|
      full_name = "vercel/#{repo.name}"
      puts "Fetching PRs for #{full_name}..."

      prs = GitHubClient.with_retry do |client|
        client.pull_requests(full_name, state: "all")
      end

      prs.each do |pr|
        details = GitHubClient.with_retry do |client|
          client.pull_request(full_name, pr.number)
        end

        PullRequest.find_or_create_by!(github_id: pr.id) do |p|
          p.repository    = repo
          p.number        = pr.number
          p.title         = pr.title
          p.updated_at_github = pr.updated_at
          p.closed_at     = pr.closed_at
          p.merged_at     = pr.merged_at
          p.author        = pr.user&.login
          p.additions     = details.additions
          p.deletions     = details.deletions
          p.changed_files = details.changed_files
          p.commit_count  = details.commits
        end
      end
    end
  end
end
