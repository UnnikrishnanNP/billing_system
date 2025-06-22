redis_url = ENV["REDIS_URL"] || "redis://localhost:6379"

Sidekiq.configure_server do |config|
  config.redis = { url: redis_url, network_timeout: 10  }
end

Sidekiq.configure_client do |config|
  config.redis = { url: redis_url, network_timeout: 10  }
end
