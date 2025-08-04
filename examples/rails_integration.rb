# Rails Integration Example for omniauth-kakao-oauth2
# Rails에서 omniauth-kakao-oauth2 사용 예제

# Gemfile에 추가 | Add to Gemfile
# gem 'omniauth-kakao-oauth2'
# gem 'omniauth-rails_csrf_protection'

# config/initializers/omniauth.rb
Rails.application.config.middleware.use OmniAuth::Builder do
  # 기본 사용법 (client_secret 없이) | Basic usage (without client_secret)
  provider :kakao, ENV['KAKAO_CLIENT_ID']
  
  # client_secret과 함께 사용 | With client_secret
  provider :kakao, ENV['KAKAO_CLIENT_ID'], ENV['KAKAO_CLIENT_SECRET']
  
  # 옵션과 함께 사용 | With options
  provider :kakao, ENV['KAKAO_CLIENT_ID'], ENV['KAKAO_CLIENT_SECRET'], {
    scope: 'profile_nickname,profile_image,account_email',
    redirect_url: 'http://localhost:3000/auth/kakao/callback'
  }
end

# config/routes.rb
Rails.application.routes.draw do
  get '/auth/kakao/callback', to: 'sessions#omniauth'
  # 기타 라우트들...
end

# app/controllers/sessions_controller.rb
class SessionsController < ApplicationController
  def omniauth
    auth = request.env['omniauth.auth']
    
    # 사용자 찾기 또는 생성 | Find or create user
    user = User.find_or_create_by(uid: auth.uid, provider: auth.provider) do |u|
      u.name = auth.info.name
      u.username = auth.info.username # 이메일이 username으로도 제공됨
      u.email = auth.info.email
      u.image = auth.info.image
      u.nickname = auth.info.nickname
    end
    
    if user.persisted?
      session[:user_id] = user.id
      redirect_to root_path, notice: '카카오 로그인이 완료되었습니다!'
    else
      redirect_to login_path, alert: '로그인 중 오류가 발생했습니다.'
    end
  end
end

# app/models/user.rb
class User < ApplicationRecord
  validates :uid, presence: true
  validates :provider, presence: true
  validates :email, presence: true, uniqueness: true
  
  def self.from_kakao_omniauth(auth)
    where(uid: auth.uid, provider: auth.provider).first_or_create! do |user|
      user.name = auth.info.name
      user.username = auth.info.username
      user.email = auth.info.email
      user.image = auth.info.image
      user.nickname = auth.info.nickname
    end
  end
end

# 마이그레이션 예제 | Migration example
# rails generate migration CreateUsers uid:string provider:string name:string username:string email:string image:string nickname:string
# rails db:migrate

# 환경 변수 설정 예제 (.env 파일)
# KAKAO_CLIENT_ID=your_kakao_rest_api_key
# KAKAO_CLIENT_SECRET=your_kakao_client_secret # optional

# 뷰 예제 | View example
# <%= link_to "카카오로 로그인", "/auth/kakao", method: :post, class: "btn btn-warning" %>
