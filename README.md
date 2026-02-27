# DR TV Guide Web Scraper

This project is a Ruby-based web scraper that extracts TV program schedules from:

https://www.dr.dk/drtv/tv-guide

The scraper retrieves schedule data for a selected day and captures:

- Channel Name
- Program Start Time
- Program Title
- Program End Time

The data is exported in CSV format.

---

## 📦 Dependencies

- Ruby (>= 2.7 recommended)
- HTTParty gem

Install dependency:

gem install httparty

---

## 🚀 How to Run

1. Clone or download the project.
2. Open terminal in project directory.
3. Run:

ruby dr_tv_scraper.rb

4. The output CSV file will be generated in the same directory.

---

## 📄 Output Format

The output file is a CSV with the following structure:

Channel Name | Program Start Time | Program Title | Program End Time

Example:

DR1 | 23:20 | Gift ved første blik UK IX (5:36) | 00:15

---

## 🧠 Technical Notes

- The DR TV Guide website is dynamically rendered using JavaScript.
- The scraper extracts data from the internal JSON API used by the frontend.
- The solution follows Object-Oriented Programming principles:
  - TVProgram class (Model)
  - DRTVScraper class (Service Layer)

---

## 📷 Sample Output

A sample output file `sample_output.csv` is included in this submission.