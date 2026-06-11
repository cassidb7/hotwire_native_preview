require_relative "test_helper"

class HotwireNativePreviewControllerTest < ActionDispatch::IntegrationTest
  test "enable sets the preview cookie" do
    post "/hotwire_native_preview/enable"

    assert_response :redirect
    assert_equal "true", cookies[HotwireNativePreview::COOKIE_NAME]
  end

  test "disable clears the preview cookie" do
    post "/hotwire_native_preview/enable"

    post "/hotwire_native_preview/disable"

    assert_response :redirect

    get "/"

    assert_response :success
    assert_includes response.body, "[native OFF]"
  end

  test "root page renders enabled toggle" do
    cookies[HotwireNativePreview::COOKIE_NAME] = "true"

    get "/"

    assert_response :success
    assert_includes response.body, "[native ON]"
    assert_includes response.body, "action=\"/hotwire_native_preview/disable\""
    assert_includes response.body, 'method="post"'
  end

  test "root page renders disabled toggle" do
    get "/"

    assert_response :success
    assert_includes response.body, "[native OFF]"
    assert_includes response.body, "action=\"/hotwire_native_preview/enable\""
  end

  test "toggle can be hidden via configuration" do
    original = HotwireNativePreview.configuration.show_toggle
    HotwireNativePreview.configuration.show_toggle = false

    get "/"

    assert_response :success
    refute_includes response.body, "[native ON]"
    refute_includes response.body, "[native OFF]"
  ensure
    HotwireNativePreview.configuration.show_toggle = original
  end
end
