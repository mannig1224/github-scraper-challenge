# app/environment.rb
require "bundler/setup"
Bundler.require

require "yaml"
require "active_record"
require "dotenv/load"
# Load DB config
db_config = YAML.load_file("config/database.yml")["development"]
ActiveRecord::Base.establish_connection(db_config)

# Load all models
Dir["#{__dir__}/models/*.rb"].each { |file| require file }

# Load all services
Dir["#{__dir__}/services/*.rb"].each { |file| require file }

