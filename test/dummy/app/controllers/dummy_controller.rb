class DummyController < ActionController::Base
  def show
    render inline: <<~ERB
      <html>
        <body>
          <p>Dummy page</p>
          <%= hotwire_native_preview_toggle %>
        </body>
      </html>
    ERB
  end
end
