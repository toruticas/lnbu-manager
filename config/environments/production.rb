Rails.application.configure do
  config.cache_classes = true
  config.eager_load = true
  config.consider_all_requests_local       = false
  config.action_controller.perform_caching = true
  config.serve_static_files = ENV['RAILS_SERVE_STATIC_FILES'].present?
  config.assets.js_compressor = :uglifier
  config.assets.compile = true
  config.assets.digest = true
  config.log_level = :debug
  config.i18n.fallbacks = true
  config.active_support.deprecation = :notify
  config.log_formatter = ::Logger::Formatter.new
  config.active_record.dump_schema_after_migration = false

  config.action_mailer.default_url_options = { :host => ENV["MAILER_HOST"] }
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
end
