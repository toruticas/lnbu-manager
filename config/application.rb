require File.expand_path('../boot', __FILE__)

require 'rails/all'

Bundler.require(*Rails.groups)

module TestApp
  class Application < Rails::Application
    config.active_record.raise_in_transactional_callbacks = true
    config.i18n.available_locales = [:en, :"pt-BR"]
    config.i18n.default_locale = :"pt-BR"

    # Paperclip.options[:command_path] = "/usr/local/bin/identify"
  end
end
