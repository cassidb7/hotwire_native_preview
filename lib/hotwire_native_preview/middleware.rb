module HotwireNativePreview
  class Middleware
    def initialize(app)
      @app = app
    end

    def call(env)
      if HotwireNativePreview.enabled_environment?(HotwireNativePreview.current_environment) && HotwireNativePreview.preview_enabled?(env)
        env = env.dup
        env["hotwire_native_preview.original_user_agent"] = env["HTTP_USER_AGENT"]
        env["HTTP_USER_AGENT"] = HotwireNativePreview.preview_user_agent
      end

      @app.call(env)
    end
  end
end
