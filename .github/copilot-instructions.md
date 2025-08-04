# Copilot Instructions for omniauth-kakao-oauth2

<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

## Project Overview
This is a Ruby gem that provides a standard OmniAuth OAuth2 strategy for Kakao authentication. The key improvement over existing Kakao OAuth gems is that it properly handles the client_secret parameter by including it in the request body instead of headers, as required by Kakao's API.

## Code Guidelines
- Follow standard OmniAuth OAuth2 strategy patterns
- Ensure client_secret is passed in request body, not headers
- Use proper Ruby gem conventions and structure
- Include comprehensive tests for OAuth flow
- Follow semantic versioning
- Maintain compatibility with omniauth-oauth2 gem

## Key Features
- Standard OmniAuth provider syntax: `provider :kakao_oauth2, client_id, client_secret, options`
- Proper handling of client_secret in request body for Kakao API compatibility
- Support for Kakao's profile scopes (profile_nickname, profile_image, account_email)
- Robust error handling for Kakao-specific OAuth responses

## Implementation Notes
- Override `build_access_token` method to include client_secret in request body
- Use `token_params` to merge client_secret into OAuth2 token request
- Ensure proper callback URL handling for Kakao's redirect requirements
