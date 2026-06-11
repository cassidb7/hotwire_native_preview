require_relative "lib/hotwire_native_preview/version"

Gem::Specification.new do |spec|
  spec.name = "hotwire_native_preview"
  spec.version = HotwireNativePreview::VERSION
  spec.authors = ["OpenCode"]
  spec.email = ["cassidb7@gmail.com"]

  spec.summary = "Preview Hotwire Native request branches in a browser"
  spec.description = "A development-only Rails engine that simulates Hotwire Native request state so native-specific rendering paths can be previewed in a normal browser."
  spec.homepage = "https://github.com/cassidb7/hotwire_native_preview"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir.chdir(__dir__) do
    Dir[
      "LICENSE",
      "README.md",
      "lib/**/*",
      "app/**/*"
    ]
  end

  spec.require_paths = ["lib"]

  spec.metadata = {
    "source_code_uri"       => "https://github.com/cassidb7/hotwire_native_preview",
    "homepage_uri"          => "https://github.com/cassidb7/hotwire_native_preview",
    "rubygems_mfa_required" => "true"
  }

  spec.add_dependency "railties", ">= 7.0"
  spec.add_dependency "actionpack", ">= 7.0"
  spec.add_dependency "activesupport", ">= 7.0"
  spec.add_dependency "activemodel", ">= 7.0"

  spec.add_development_dependency "minitest", ">= 5.0"
  spec.add_development_dependency "rack-test", ">= 2.0"
end
