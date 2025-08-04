# frozen_string_literal: true

require "omniauth-oauth2"

module OmniAuth
  module Strategies
    # OmniAuth OAuth2 strategy for Kakao authentication
    # This strategy properly handles client_secret in the request body as required by Kakao's API
    class KakaoOauth2 < OmniAuth::Strategies::OAuth2
      option :name, :kakao

      option :client_options,
             site: "https://kauth.kakao.com",
             authorize_url: "/oauth/authorize",
             token_url: "/oauth/token"

      option :scope, "profile_nickname,profile_image"

      # User ID from Kakao
      uid { raw_info["id"].to_s }

      # User information mapping
      info do
        {
          name: raw_info.dig("properties", "nickname"),
          username: kakao_email, # 이메일을 username으로도 제공
          email: kakao_email,
          image: raw_info.dig("properties", "profile_image") || raw_info.dig("properties", "thumbnail_image"),
          nickname: raw_info.dig("properties", "nickname")
        }
      end

      # Extra information (sb-omniauth-kakao 호환성을 위해 properties 추가)
      extra do
        {
          raw_info: raw_info,
          kakao_account: raw_info["kakao_account"],
          properties: raw_info["properties"] # sb-omniauth-kakao 호환성
        }
      end

      # Override to include client_secret in request body instead of header
      def build_access_token
        verifier = request.params["code"]
        
        # Build token parameters with optional client_secret in the body
        token_params = {
          redirect_uri: callback_url,
          client_id: options.client_id,
          grant_type: "authorization_code"
        }
        
        # Include client_secret only if provided (optional parameter)
        token_params[:client_secret] = options.client_secret if options.client_secret
        
        # Merge any additional token parameters
        token_params.merge!(options.token_params || {})

        client.auth_code.get_token(verifier, token_params, deep_symbolize(options.auth_token_params || {}))
      end

      private

      # Get user information from Kakao API
      def raw_info
        @raw_info ||= access_token.get("https://kapi.kakao.com/v2/user/me").parsed
      end

      # Extract email if available and verified
      def kakao_email
        account = raw_info["kakao_account"]
        return nil unless account

        if account["has_email"] && account["is_email_verified"] && account["is_email_valid"]
          account["email"]
        end
      end

      # Callback URL for OAuth flow (redirect_url 옵션 지원)
      def callback_url
        options.redirect_url || options.redirect_path || (full_host + callback_path)
      end

      # Deep symbolize hash keys (from omniauth-oauth2)
      def deep_symbolize(options)
        options.each_with_object({}) do |(key, value), hash|
          hash[key.to_sym] = value.is_a?(Hash) ? deep_symbolize(value) : value
        end
      end
    end
  end
end

# Register the strategy with OmniAuth
OmniAuth.config.add_camelization "kakao", "KakaoOauth2"
