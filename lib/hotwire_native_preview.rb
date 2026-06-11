require "active_support"
require "active_model"
require "action_dispatch"
require "action_controller/railtie"
require "hotwire_native_preview/version"
require "hotwire_native_preview/helper"
require "hotwire_native_preview/middleware"
require "hotwire_native_preview/engine"

module HotwireNativePreview
  class Configuration
    attr_accessor :show_toggle

    def initialize
      @show_toggle = true
    end
  end

  COOKIE_NAME = "hotwire_native_preview.enabled"
  DEFAULT_USER_AGENT = "Hotwire Native Preview"

  module_function

  def enabled_environment?(environment = current_environment)
    %w[development test].include?(environment.to_s)
  end

  def configuration
    @configuration ||= Configuration.new
  end

  def configure
    yield(configuration)
  end

  def current_environment
    return Rails.env if defined?(::Rails) && ::Rails.respond_to?(:env)

    ENV["RAILS_ENV"] || ENV["RACK_ENV"] || "development"
  end

  def preview_enabled?(request_or_env)
    return false if request_or_env.nil?

    cookies = request_or_env.respond_to?(:cookies) ? request_or_env.cookies : ActionDispatch::Request.new(request_or_env).cookies
    ActiveModel::Type::Boolean.new.cast(cookies[COOKIE_NAME])
  end

  def preview_user_agent
    DEFAULT_USER_AGENT
  end

  def show_toggle_for?(request)
    return false unless enabled_environment?

    setting = configuration.show_toggle
    return false if setting == false

    return !!setting.call(request) if setting.respond_to?(:call)

    !!setting
  end
end
