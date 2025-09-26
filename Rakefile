# Rakefile
require_relative "app/environment"
require "active_record"
require "rake"

namespace :db do
  desc "Run migrations"
  task :migrate do
    ActiveRecord::MigrationContext.new("db/migrate").migrate
  end
end
