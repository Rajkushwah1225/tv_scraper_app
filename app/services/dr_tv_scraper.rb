require 'selenium-webdriver'
require 'nokogiri'
require 'csv'
require 'json'

class DrTvScraper
  URL = "https://www.dr.dk/drtv/tv-guide"

  def call
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument("--headless")
    options.add_argument("--disable-gpu")
    options.add_argument("--disable-popup-blocking")
    options.add_argument("--no-sandbox")
    options.add_argument("--disable-dev-shm-usage")

    programs = []

    driver = Selenium::WebDriver.for(:chrome, options: options)
    begin
      driver.get(URL)

      wait = Selenium::WebDriver::Wait.new(timeout: 30)
      wait.until { driver.find_elements(css: ".tvGuideItem__container").any? }

      html = driver.page_source
      doc = Nokogiri::HTML(html)

      doc.css(".tvGuideItem__container").each do |item|
        channel = item.at_css(".tvGuideItem__channelName")&.text&.strip&.squeeze(" ")
        start_time = item.at_css(".tvGuideItem__startTime")&.text&.strip
        title = item.at_css(".tvGuideItem__title")&.text&.strip
        end_time = item.at_css(".tvGuideItem__endTime")&.text&.strip

        programs << {
          channel_name: channel || "Unknown",
          start_time:   start_time,
          title:        title,
          end_time:     end_time
        }
      end

      if programs.empty?
        puts "Warning: No TV programs found. Check the page structure or your selectors."
      end

      CSV.open("tv_programs.csv", "w") do |csv|
        csv << ["Channel", "Start Time", "Title", "End Time"]
        programs.each do |p|
          csv << [p[:channel_name], p[:start_time], p[:title], p[:end_time]]
        end
      end

      File.write("tv_programs.json", JSON.pretty_generate(programs))
    rescue => e
      puts "Scraper failed: #{e.message}"
    ensure
      driver.quit
    end

    programs
  end
end
