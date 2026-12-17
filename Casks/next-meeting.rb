cask "next-meeting" do
  version "1.0.4"
  sha256 "40dc64a80572f823fd03ea070d00a2b30664a9ec513da541037da6482080cb8f"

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
