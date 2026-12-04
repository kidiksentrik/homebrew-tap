cask "cal-ondemand" do
  version "1.9.6"
  sha256 "4b00b5ff52afc7c9e5c491f15b8ffb972384a7dae66b7e5f81acaedf7cb30908"

  url "https://github.com/kidiksentrik/Calendar-On-Demand/releases/download/v#{version}/Calendar-On-Demand-Mac-#{version}.dmg"
  name "Calendar-On-Demand"
  desc "Always-on desktop Google Calendar & Google Tasks widget"
  homepage "https://cal-ondemand.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Calendar-On-Demand.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Calendar-On-Demand.app"]
  end

  zap trash: [
    "~/Library/Application Support/calendar-on-demand",
    "~/Library/Preferences/com.calendar.ondemand.plist",
    "~/Library/Saved Application State/com.calendar.ondemand.savedState",
  ]
end
