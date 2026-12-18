cask "world-time" do
  version "1.1.0"
  sha256 "e656895ed4072418446876f92cb9b4093a819aad20f4917f060626332b4cb177"

  url "https://github.com/gitSambhal/world-time/releases/download/v#{version}/WorldTime-#{version}.zip"
  name "World Time"
  desc "Menu bar and Dock clock for checking time in other timezones"
  homepage "https://gitsambhal.github.io/world-time/"

  depends_on macos: :ventura

  app "WorldTime.app"

  # The app is not notarized. Remove the quarantine flag so it starts at once.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/WorldTime.app"]
  end

  zap trash: "~/Library/Preferences/local.personal.worldtime.plist"
end
