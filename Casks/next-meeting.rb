cask "next-meeting" do
  version "1.0.0"
  sha256 "0e29762874d899ec37b1faeae173a01dbc93eeea9b3c3964de59d0642f421338"

  url "https://github.com/gitSambhal/next-meeting/releases/download/v#{version}/Next-Meeting.zip"
  name "Next Meeting"
  desc "Menu bar app that shows meetings left today, with a one-click Join button"
  homepage "https://gitsambhal.github.io/next-meeting/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Next Meeting.app"

  # The app is not notarized. Remove the quarantine flag so it opens without a warning.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Next Meeting.app"]
  end

  zap trash: "~/Library/Preferences/app.nextmeeting.menubar.plist"
end
