require_relative '../config/environment'

puts "Running DR TV Guide Scraper..."

scraper = DrTvScraper.new

begin
  programs = scraper.call
rescue => e
  puts "Scraper execution failed: #{e.message}"
  programs = []
end

puts "Programs scraped: #{programs.count}"

programs.first(10).each do |p|
  puts "#{p[:channel_name]} | #{p[:start_time]} | #{p[:title]} | #{p[:end_time]}"
end
