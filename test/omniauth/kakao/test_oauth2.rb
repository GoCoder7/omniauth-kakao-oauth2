# frozen_string_literal: true

require "test_helper"

class TestOmniauthKakaoOauth2 < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::Omniauth::Kakao::Oauth2::VERSION
  end

  def test_strategy_registration
    assert_includes OmniAuth::Strategies.constants, :KakaoOauth2
  end

  def test_strategy_name
    strategy = OmniAuth::Strategies::KakaoOauth2.new(nil)
    assert_equal :kakao, strategy.options.name
  end
end
