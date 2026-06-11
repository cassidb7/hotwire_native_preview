module HotwireNativePreview
  module Helper
    def hotwire_native_preview_enabled?
      HotwireNativePreview.preview_enabled?(request)
    end

    def hotwire_native_preview_toggle
      return unless request.format.html?
      return unless HotwireNativePreview.show_toggle_for?(request)

      render "hotwire_native_preview/toggle"
    end
  end
end
