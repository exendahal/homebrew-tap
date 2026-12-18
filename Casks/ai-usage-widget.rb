cask "ai-usage-widget" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  # Linux Homebrew loads every cask in a tap. Without a Linux value it fails to load, and
  # that breaks brew uninstall of the formula of the same name.
  sha256 arm:          "95e3aab030a9e32cddb4f5f452b272227a360f5d65fb5f84a77c934d6af52133",
         intel:        "52ca673ca0eddd655b9f06abc55b0ef9aefab8a217385c1ec69377fc3c8f8fac",
         x86_64_linux: "52ca673ca0eddd655b9f06abc55b0ef9aefab8a217385c1ec69377fc3c8f8fac"

  url "https://github.com/exendahal/ai-usage-widget/releases/download/v#{version}/AiUsageWidget-macos-#{arch}-#{version}.tar.gz"
  name "AI Usage Widget"
  desc "Menu bar figure for Claude and Codex plan usage"
  homepage "https://github.com/exendahal/ai-usage-widget"

  auto_updates true
  app "AiUsageWidget.app"

  # The build is unsigned; this is the step the README otherwise asks users to run by hand.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AiUsageWidget.app"]
  end
end
