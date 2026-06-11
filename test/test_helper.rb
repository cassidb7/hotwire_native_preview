ENV["RAILS_ENV"] ||= "test"
ENV["RACK_ENV"] ||= "test"

require "minitest/autorun"
require "rack/test"
require "rack/mock"
require "action_controller/railtie"
require "hotwire_native_preview"

class TestApp < Rails::Application
  config.root = File.expand_path("dummy", __dir__)
  config.eager_load = false
  config.secret_key_base = "test-secret-key-base"
  config.hosts.clear
  config.consider_all_requests_local = true
  config.action_controller.allow_forgery_protection = false
end

Rails.application.initialize!

class TestResponseApp
  attr_reader :calls

  def initialize
    @calls = []
  end

  def call(env)
    @calls << env
    [200, { "Content-Type" => "text/plain" }, [env["HTTP_USER_AGENT"].to_s]]
  end
end
