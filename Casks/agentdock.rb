cask "agentdock" do
  version "1.2.0"
  sha256 "71d18b288de21dce109eba61f49bc0c0a1beab585acab3f6bb5acaee989d1b4d"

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
