# Example Usage of omniauth-kakao-oauth2

This directory contains a simple example demonstrating how to use the omniauth-kakao-oauth2 gem in a Rails application.

## Setup

1. **Install the gem locally:**
   ```bash
   cd ..
   bundle exec rake install
   ```

2. **Create a new Rails app:**
   ```bash
   rails new kakao_auth_example
   cd kakao_auth_example
   ```

3. **Add to Gemfile:**
   ```ruby
   gem 'omniauth-kakao-oauth2'
   gem 'omniauth-rails_csrf_protection'
   ```

4. **Configure OmniAuth (config/initializers/omniauth.rb):**
   ```ruby
   Rails.application.config.middleware.use OmniAuth::Builder do
     # client_secret 없이 사용 (기본) | Without client_secret (basic)
     provider :kakao, ENV['KAKAO_CLIENT_ID']
     
     # client_secret과 함께 사용 | With client_secret
     provider :kakao, ENV['KAKAO_CLIENT_ID'], ENV['KAKAO_CLIENT_SECRET']
     
     # 옵션과 함께 사용 | With options
     provider :kakao, 
              ENV['KAKAO_CLIENT_ID'], 
              ENV['KAKAO_CLIENT_SECRET'], # optional
              {
                scope: 'profile_nickname,profile_image,account_email',
                redirect_url: 'http://localhost:3000/auth/kakao/callback'
              }
   end
   ```

5. **Add routes (config/routes.rb):**
   ```ruby
   get '/auth/:provider/callback', to: 'sessions#omniauth'
   ```

6. **Add controller (app/controllers/sessions_controller.rb):**
   ```ruby
   class SessionsController < ApplicationController
     def omniauth
       auth = request.env['omniauth.auth']
       render json: {
         provider: auth.provider,
         uid: auth.uid,
         info: auth.info,
         credentials: auth.credentials
       }
     end
   end
   ```

## Testing

Navigate to `http://localhost:3000/auth/kakao` to start the authentication flow.

## Expected Response

```json
{
  "provider": "kakao",
  "uid": "123456789",
  "info": {
    "name": "John Doe",
    "username": "john@example.com",
    "email": "john@example.com",
    "image": "https://...",
    "nickname": "johndoe"
  },
  "credentials": {
    "token": "ACCESS_TOKEN",
    "expires_at": 1234567890,
    "expires": true
  }
}
```
