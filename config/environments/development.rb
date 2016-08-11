Rails.application.configure do
  config.cache_classes = false
  config.eager_load = false
  config.consider_all_requests_local       = true
  config.action_controller.perform_caching = false
  config.action_mailer.raise_delivery_errors = false
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.assets.debug = true
  config.assets.digest = true
  config.assets.raise_runtime_errors = true

  config.action_mailer.default_url_options = { :host => 'localhost:3000'}
  config.action_mailer.delivery_method = :smtp

  ActionMailer::Base.smtp_settings = {
    :user_name => ENV["MAILER_USERNAME"],
    :password => ENV["MAILER_PASSWORD"],
    :address => ENV["MAILER_ADDRESS"],
    :port => ENV["MAILER_PORT"],
    :authentication => :plain,
    :enable_starttls_auto => true
  }

  config.paperclip_defaults = {
    :storage => :s3,
    :s3_credentials => {
      :bucket => ENV["S3_BUCKET_NAME"],
      :access_key_id => ENV["S3_ACCESS_KEY_ID"],
      :secret_access_key => ENV["S3_SECRET_ACCESS_KEY"]
    }
  }

  config.middleware.insert_after ActionDispatch::Static, Rack::LiveReload
  config.middleware.insert_before Rack::Lock, Rack::LiveReload
end
