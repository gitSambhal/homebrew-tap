cask "world-time" do
  version "1.0.1"
  sha256 "693c2c6f8fa40b74ec5247f37cedf86d5c73fdd867da4d657107e94572d438c5"

  url "https://github.com/gitSambhal/world-time/releases/download/v#{version}/WorldTime-#{version}.zip"
  name "World Time"
  desc "Menu bar and Dock clock for checking time in other timezones"
  homepage "https://gitsambhal.github.io/world-time/"

  depends_on macos: ">= :ventura"

  app "WorldTime.app"

  # The app is not notarized. Remove the quarantine flag so it starts at once.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/WorldTime.app"]
  end

  zap trash: "~/Library/Preferences/local.personal.worldtime.plist"
end
