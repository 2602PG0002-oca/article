require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module NoGemSearchPractice
  class Application < Rails::Application
    config.load_defaults 8.1
    config.time_zone = "Tokyo"
    config.i18n.default_locale = :ja
    config.autoload_lib(ignore: %w[assets tasks])
  end
end