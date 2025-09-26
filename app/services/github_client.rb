# app/services/github_client.rb
require "octokit"

module GitHubClient
  def self.client
    @client ||= Octokit::Client.new(access_token: ENV["GITHUB_TOKEN"])
  end

  def self.with_retry
    retries = 0
    begin
      yield client
    rescue Octokit::TooManyRequests => e
      reset_time = e.response_headers["x-ratelimit-reset"].to_i
      sleep_seconds = [reset_time - Time.now.to_i, 60].max
      puts "⚠️  Rate limit hit. Sleeping for #{sleep_seconds} seconds..."
      sleep sleep_seconds
      retry
    rescue StandardError => e
      retries += 1
      if retries <= 3
        puts "⚠️  Error: #{e.message}. Retrying (#{retries}/3)..."
        sleep 2**retries
        retry
      else
        puts "❌ Failed after 3 retries: #{e.message}"
      end
    end
  end
end
