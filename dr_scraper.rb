require 'httparty'
require 'json'
require 'csv'
require 'date'

# ===============================
# Model Class: Represents a TV Program
# ===============================
class TVProgram
  attr_reader :channel_name, :start_time, :end_time, :title

  def initialize(channel_name:, start_time:, end_time:, title:)
    @channel_name = channel_name
    @start_time   = format_time(start_time)
    @end_time     = format_time(end_time)
    @title        = title
  end

  def to_csv_row
    [@channel_name, @start_time, @title, @end_time]
  end

  private

  # Convert ISO8601 time to HH:MM format
  def format_time(time_string)
    DateTime.parse(time_string).strftime("%H:%M")
  rescue
    "N/A"
  end
end


# ===============================
# Service Class: DR TV Scraper
# ===============================
class DRTVScraper
  API_URL = "https://prod95-cdn.dr-massive.com/api/schedules"

  # Known DR channel IDs (can be expanded)
  CHANNELS = {
    "20875" => "DR1",
    "20876" => "DR2",
    "20892" => "DR Ramasjang",
    "192099" => "DR Ultra"
  }

  def initialize(date = Date.today - 1)
    @date = date.strftime("%Y-%m-%d")
    @programs = []
  end

  def run
    puts "Fetching DR TV schedule for #{@date}..."

    response = HTTParty.get(API_URL, query: query_params, headers: headers)

    unless response.code == 200
      puts "Error: API request failed with status #{response.code}"
      return
    end

    parse_response(response.parsed_response)
    export_to_csv
  end

  private

  def query_params
    {
      channels: CHANNELS.keys.join(","),
      date: @date,
      device: "web_browser",
      duration: 24,
      geoLocation: "abroad",
      hour: 0,
      isDeviceAbroad: true,
      lang: "da",
      segments: "drtv,optedin",
      sub: "Anonymous2"
    }
  end

  def headers
    {
      "Accept" => "application/json",
      "User-Agent" => "Mozilla/5.0"
    }
  end

  def parse_response(json)
    json.each do |channel_data|
      channel_id = channel_data["channelId"]
      channel_name = CHANNELS[channel_id] || "Unknown Channel"

      channel_data["schedules"].each do |program|
        @programs << TVProgram.new(
          channel_name: channel_name,
          start_time: program["startDate"],
          end_time: program["endDate"],
          title: program.dig("item", "title")
        )
      end
    end
  end

  def export_to_csv
    filename = "dr_tv_schedule_#{@date}.csv"

    CSV.open(filename, "w") do |csv|
      csv << ["Channel Name", "Start Time", "Program Title", "End Time"]
      @programs.each { |program| csv << program.to_csv_row }
    end

    puts "Successfully exported #{@programs.count} programs."
    puts "File saved as: #{filename}"
  end
end


# ===============================
# Execution
# ===============================
# DRTVScraper.new(Date.new(2026, 2, 26)).run
DRTVScraper.new.run
