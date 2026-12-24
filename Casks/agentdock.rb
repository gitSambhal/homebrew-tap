cask "agentdock" do
  version "1.1.1"
  sha256 "75719919ab54999c3edd066829088f0558716207ba2434bf6f99ecf2b8571924"

  url "https://github.com/gitSambhal/agentdock/releases/download/v#{version}/AgentDock.dmg"
  name "Suhail Akhtar's AgentDock"
  desc "Answers Claude Code permission requests from the notch or the Dock"
  homepage "https://gitsambhal.github.io/agentdock/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "AgentDock.app"

  # The app is not notarized. Remove the quarantine flag so it opens without a warning.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AgentDock.app"]
  end

  zap trash: [
    "~/Library/Application Support/AgentDock",
    "~/Library/Preferences/app.agentdock.menubar.plist",
  ]

  caveats <<~EOS
    Apple did not notarize AgentDock. This cask removes the quarantine flag,
    so macOS does not check the app at the first start.

    Open AgentDock, then add the hook to your Claude Code settings:
      https://gitsambhal.github.io/agentdock/#install
  EOS
end
