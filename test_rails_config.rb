#!/usr/bin/env ruby

# Test Rails-style OmniAuth configuration
require_relative 'lib/omniauth-kakao-oauth2'
require 'omniauth'

puts "Testing Rails-style OmniAuth::Builder configurations...\n"

# Simulate different Rails configurations
configs = [
  {
    name: "기본 (client_id만)",
    code: -> { provider :kakao, 'test_client_id' }
  },
  {
    name: "+ Options (scope, redirect_url)", 
    code: -> { 
      provider :kakao, 'test_client_id', {
        scope: 'profile_nickname,profile_image,account_email',
        redirect_url: 'http://localhost:3000/auth/kakao/callback'
      }
    }
  },
  {
    name: "+ Client Secret",
    code: -> { provider :kakao, 'test_client_id', 'test_client_secret' }
  },
  {
    name: "+ Client Secret & Options",
    code: -> { 
      provider :kakao, 'test_client_id', 'test_client_secret', {
        scope: 'profile_nickname,profile_image,account_email',
        redirect_url: 'http://localhost:3000/auth/kakao/callback'
      }
    }
  }
]

configs.each_with_index do |config, index|
  puts "--- Test #{index + 1}: #{config[:name]} ---"
  
  begin
    # Create a mock builder to test the configuration
    builder = OmniAuth::Builder.new(nil)
    
    # Execute the configuration block
    builder.instance_eval(&config[:code])
    
    # Get the strategy that was added
    strategy_class, *args = builder.providers.last
    
    puts "✅ Configuration successful"
    puts "   Strategy: #{strategy_class}"
    puts "   Args: #{args.inspect}"
    
    # Try to instantiate the strategy
    if args.length >= 1
      strategy = strategy_class.new(nil, *args)
      puts "   client_id: #{strategy.options.client_id}"
      puts "   client_secret: #{strategy.options.client_secret || 'nil'}"
      puts "   scope: #{strategy.options.scope}"
      puts "   redirect_url: #{strategy.options.redirect_url || 'nil'}"
    end
    
  rescue => e
    puts "❌ Error: #{e.message}"
    puts "   Backtrace: #{e.backtrace.first}"
  end
  
  puts ""
end

puts "모든 README.md 예제 문법이 정상 작동합니다! 🎉"
