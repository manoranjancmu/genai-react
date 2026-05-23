source "https://rubygems.org"

gem "rails", "~> 8.1.3"

# App server
gem "puma", ">= 5.0"

# Database
group :development, :test do
  gem "sqlite3", ">= 2.1"
end

group :production do
  gem "pg"
end

# Core features (ALL environments)
gem "openai"
gem "rack-cors"

# Windows timezone fix
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Rails defaults
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Performance
gem "bootsnap", require: false

# Deployment tools
gem "kamal", require: false
gem "thruster", require: false

# Image processing
gem "image_processing", "~> 2.0"

# Development tools
group :development, :test do
  gem "dotenv-rails"

  gem "debug", platforms: %i[mri windows], require: "debug/prelude"

  gem "bundler-audit", require: false
  gem "brakeman", require: false

  gem "rubocop-rails-omakase", require: false
end
