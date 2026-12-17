cask "next-meeting" do
  version "1.0.2"
  sha256 "1a083ed374589e1c1bb5fbb7b42c5cdef9b9d525708e3d3686110fa3de2f414b"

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
