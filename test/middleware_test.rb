require_relative "test_helper"

class MiddlewareTest < Minitest::Test
  include Rack::Test::Methods

  def app
    @app ||= TestResponseApp.new
  end

  def test_does_not_change_user_agent_without_cookie
    middleware = HotwireNativePreview::Middleware.new(app)
    status, _headers, body = middleware.call(Rack::MockRequest.env_for("/", "HTTP_USER_AGENT" => "Browser UA"))

    assert_equal 200, status
    assert_equal ["Browser UA"], body
  end

  def test_changes_user_agent_when_preview_cookie_enabled
    middleware = HotwireNativePreview::Middleware.new(app)
    env = Rack::MockRequest.env_for("/", "HTTP_USER_AGENT" => "Browser UA", "HTTP_COOKIE" => "#{HotwireNativePreview::COOKIE_NAME}=true")

    status, _headers, body = middleware.call(env)

    assert_equal 200, status
    assert_equal [HotwireNativePreview.preview_user_agent], body
    assert_equal "Browser UA", app.calls.last["hotwire_native_preview.original_user_agent"]
  end
end
