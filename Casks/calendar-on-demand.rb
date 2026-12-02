cask "calendar-on-demand" do
  version "1.9.4"
  sha256 "eebf522ee488883f689eaa69cffcc523203082fbe0da553a5e141cc22d65324c"

  url "https://github.com/kidiksentrik/Calendar-On-Demand/releases/download/v#{version}/Calendar-On-Demand-Mac-#{version}.dmg",
      verified: "github.com/kidiksentrik/Calendar-On-Demand/"
  name "Calendar-On-Demand"
  desc "Always-on desktop Google Calendar & Google Tasks widget"
  homepage "https://cal-ondemand.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Calendar-On-Demand.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Calendar-On-Demand.app"]
  end

  zap trash: [
    "~/Library/Application Support/calendar-on-demand",
    "~/Library/Preferences/com.calendar.ondemand.plist",
    "~/Library/Saved Application State/com.calendar.ondemand.savedState",
  ]
end
