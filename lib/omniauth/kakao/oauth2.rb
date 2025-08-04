# frozen_string_literal: true

require_relative "oauth2/version"
require_relative "../strategies/kakao_oauth2"

module Omniauth
  module Kakao
    module Oauth2
      class Error < StandardError; end
    end
  end
end
