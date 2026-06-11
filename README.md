# hotwire_native_preview

Design your Hotwire Native views in the browser.

Building native-specific layouts means constantly switching to a simulator to see your changes. By the time you mount it, your mental context is gone. This gem activates native rendering paths in your browser so you can style with DevTools open, live reload running, and everything else you already rely on.

If you already know the Hotwire Native User-Agent your app checks for, you can mimic it manually in browser DevTools. This gem packages that trick into a repeatable toggle so you do not have to remember the exact setup, and it gives teams a simple shared workflow.

## Install

```ruby
group :development, :test do
  gem "hotwire_native_preview"
end
```

```ruby
# config/initializers/hotwire_native_preview.rb
HotwireNativePreview.configure do |config|
  config.show_toggle = true
end
```

```erb
<!-- app/views/layouts/application.html.erb -->
<%= hotwire_native_preview_toggle %>
```

## Usage

1. Add `<%= hotwire_native_preview_toggle %>` to a layout used in development
2. Use the floating `[native OFF]` / `[native ON]` toggle in the browser to switch preview mode
3. Style your native views with full browser tooling, then switch it back off when done

The toggle is sticky. Once enabled, every request in that browser session runs through native rendering paths until you explicitly disable it.

## Why use this instead of DevTools?

DevTools can spoof the User-Agent directly, and for some teams that is enough.

This gem is mainly useful when you want:

- a visible in-app toggle instead of a browser setting you have to remember
- a repeatable workflow for teammates who do not already know the Hotwire Native UA trick
- per-session switching without reconfiguring DevTools each time
- a small Rails-native integration point you can leave in your development layout

## What it simulates

- Activates `hotwire_native_app?` and similar User-Agent-based helpers
- Shows native-specific layouts, conditionally rendered partials, and CSS targeting native contexts
- Does **not** emulate the native shell, bridge component behavior, or navigation stack

## How it works

A Rack middleware layer swaps `HTTP_USER_AGENT` to `"Hotwire Native Preview"` for every request in the session when the preview cookie is present. That is enough for any code path that gates on the User-Agent — the same signal the real native app sends.

The middleware, helper, and toggle routes are only mounted in `development` and `test`. In `production` the gem is inert.

## Safety

- No effect in `production`
- No app behavior changes unless the preview cookie is explicitly set
- Cookie is `httponly`, `SameSite=Lax`, and `Secure` over HTTPS
