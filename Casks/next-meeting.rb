cask "next-meeting" do
  version "1.0.1"
  sha256 "d6c659bbfd38d1703720f5dfcea7caf93855e58f7357c132635f11644eee51be"

  url "https://github.com/gitSambhal/next-meeting/releases/download/v#{version}/Next-Meeting.zip"
  name "Next Meeting"
  desc "Menu bar app that shows meetings left today, with a one-click Join button"
  homepage "https://gitsambhal.github.io/next-meeting/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Next Meeting.app"

  # The app is not notarized. Remove the quarantine flag so it opens without a warning.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Next Meeting.app"]
  end

  zap trash: "~/Library/Preferences/app.nextmeeting.menubar.plist"
end
