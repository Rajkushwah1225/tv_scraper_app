# DR TV Guide Scraper

A Ruby on Rails service that scrapes the DR TV Guide website for TV program schedules and exports the data to CSV and JSON files.

This project uses **Selenium WebDriver** to render JavaScript content, **Nokogiri** to parse HTML, and Ruby's **CSV** and **JSON** libraries to export the results.

---

## Features

- Scrapes TV program schedules from [DR TV Guide](https://www.dr.dk/drtv/tv-guide)
- Captures:
  - Channel Name
  - Start Time
  - Title
  - End Time
- Exports results to:
  - `tv_programs.csv`
  - `tv_programs.json`
- Headless browser execution with Selenium
- Handles missing data gracefully
- Includes basic error handling

---

## Requirements

- Ruby 3.2+  
- Rails 8+  
- Google Chrome installed  
- ChromeDriver compatible with your Chrome version  
- Gems:
  - `selenium-webdriver`
  - `nokogiri`
  - `csv` (built-in)
  - `json` (built-in)

---

## Setup

1. Clone the repository:

```bash
git clone <your-repo-url>
cd tv_scraper_app
