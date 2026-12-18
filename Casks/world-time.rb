cask "world-time" do
  version "1.1.1"
  sha256 "89ec7c8ff966527d25b07fa0c0ae559bca060f7b108773f390e6b2a7d0181787"

  url "https://github.com/gitSambhal/world-time/releases/download/v#{version}/WorldTime-#{version}.zip"
  name "Suhail Akhtar's World Time"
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
