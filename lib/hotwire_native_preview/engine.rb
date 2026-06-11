module HotwireNativePreview
  class Engine < ::Rails::Engine
    isolate_namespace HotwireNativePreview

    initializer "hotwire_native_preview.middleware" do |app|
      next unless HotwireNativePreview.enabled_environment?

      app.middleware.use HotwireNativePreview::Middleware
    end

    initializer "hotwire_native_preview.helpers" do
      ActiveSupport.on_load(:action_controller_base) do
        helper HotwireNativePreview::Helper
      end
    end

    initializer "hotwire_native_preview.routes" do |app|
      next unless HotwireNativePreview.enabled_environment?

      app.routes.prepend do
        scope path: "/hotwire_native_preview", module: :hotwire_native_preview do
          post "enable", to: "preview#enable"
          post "disable", to: "preview#disable"
        end
      end
    end
  end
end
