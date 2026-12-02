cask "cal-ondemand" do
  version "1.9.5"
  sha256 "97f497b9d852bcf85fd0c6268ea2ff798040b0280b91718e8eaea99ee7e578f7"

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
