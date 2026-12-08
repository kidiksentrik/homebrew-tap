cask "cal-ondemand" do
  version "1.9.7"
  sha256 "e5f1470934c2130b5cc94e933406f7e7529e07543c76c0611ec0db7657874aa6"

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
