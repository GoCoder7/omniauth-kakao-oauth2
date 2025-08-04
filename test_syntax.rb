#!/usr/bin/env ruby

# Test script to verify different provider syntax patterns
require_relative 'lib/omniauth-kakao-oauth2'

puts "Testing different provider syntax patterns..."

# Simulate OmniAuth Builder configurations
test_cases = [
  # Case 1: Basic usage
  { args: ['test_client_id'], expected: "✅ Basic usage with client_id only" },
  
  # Case 2: With options hash as second parameter  
  { args: ['test_client_id', { scope: 'profile_nickname' }], expected: "✅ Options as second parameter" },
  
  # Case 3: With client_secret as second parameter
  { args: ['test_client_id', 'test_client_secret'], expected: "✅ With client_secret" },
  
  # Case 4: With client_secret and options
  { args: ['test_client_id', 'test_client_secret', { scope: 'profile_nickname' }], expected: "✅ With client_secret and options" }
]

test_cases.each_with_index do |test_case, index|
  puts "\n--- Test Case #{index + 1} ---"
  begin
    args = test_case[:args]
    
    # Try to instantiate the strategy with different argument patterns
    if args.length == 1
      strategy = OmniAuth::Strategies::KakaoOauth2.new(nil, args[0])
      puts "#{test_case[:expected]}"
      puts "  client_id: #{strategy.options.client_id}"
      puts "  client_secret: #{strategy.options.client_secret || 'nil'}"
      
    elsif args.length == 2
      if args[1].is_a?(Hash)
        # Options as second parameter
        strategy = OmniAuth::Strategies::KakaoOauth2.new(nil, args[0], args[1])
        puts "#{test_case[:expected]}"
        puts "  client_id: #{strategy.options.client_id}"
        puts "  client_secret: #{strategy.options.client_secret || 'nil'}"
        puts "  scope: #{strategy.options.scope}"
      else
        # Client secret as second parameter
        strategy = OmniAuth::Strategies::KakaoOauth2.new(nil, args[0], args[1])
        puts "#{test_case[:expected]}"
        puts "  client_id: #{strategy.options.client_id}"
        puts "  client_secret: #{strategy.options.client_secret}"
      end
      
    elsif args.length == 3
      strategy = OmniAuth::Strategies::KakaoOauth2.new(nil, args[0], args[1], args[2])
      puts "#{test_case[:expected]}"
      puts "  client_id: #{strategy.options.client_id}"
      puts "  client_secret: #{strategy.options.client_secret}"
      puts "  scope: #{strategy.options.scope}"
    end
    
  rescue => e
    puts "❌ Error: #{e.message}"
  end
end

puts "\n--- Summary ---"
puts "All syntax patterns should work correctly for the README examples."
