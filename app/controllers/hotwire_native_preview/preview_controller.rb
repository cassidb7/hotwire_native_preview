module HotwireNativePreview
  class PreviewController < ActionController::Base
    protect_from_forgery with: :exception

    before_action :ensure_enabled_environment!

    def enable
      set_preview_cookie(true)
      redirect_back fallback_location: "/"
    end

    def disable
      set_preview_cookie(false)
      redirect_back fallback_location: "/"
    end

    private

    def ensure_enabled_environment!
      head :not_found unless HotwireNativePreview.enabled_environment?
    end

    def set_preview_cookie(enabled)
      if enabled
        cookies[HotwireNativePreview::COOKIE_NAME] = {
          value: true,
          path: "/",
          same_site: :lax,
          secure: request.ssl?,
          httponly: true
        }
      else
        response.delete_cookie HotwireNativePreview::COOKIE_NAME,
          path: "/",
          same_site: :lax,
          secure: request.ssl?,
          httponly: true
      end
    end
  end
end
