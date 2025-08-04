# frozen_string_literal: true

require_relative "lib/omniauth/kakao/oauth2/version"

Gem::Specification.new do |spec|
  spec.name = "omniauth-kakao-oauth2"
  spec.version = Omniauth::Kakao::Oauth2::VERSION
  spec.authors = ["GoCoder"]
  spec.email = ["gocoder7@gmail.com"]

  spec.summary = "OmniAuth OAuth2 strategy for Kakao with proper client_secret handling"
  spec.description = "A Ruby gem providing OmniAuth OAuth2 strategy for Kakao authentication. Unlike other Kakao OAuth gems, this properly includes client_secret in the request body as required by Kakao's API specification."
  spec.homepage = "https://github.com/GoCoder7/omniauth-kakao-oauth2"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/GoCoder7/omniauth-kakao-oauth2"
  spec.metadata["changelog_uri"] = "https://github.com/GoCoder7/omniauth-kakao-oauth2/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Dependencies for OmniAuth OAuth2 strategy
  spec.add_dependency "omniauth", "~> 2.1"
  spec.add_dependency "omniauth-oauth2", "~> 1.8"

  # Development dependencies
  spec.add_development_dependency "bundler", "~> 2.0"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rubocop", "~> 1.21"
end
