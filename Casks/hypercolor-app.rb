# frozen_string_literal: true

# Homebrew cask for the Hypercolor desktop app.
# Updated by CI from signed and notarized release artifacts.

cask "hypercolor-app" do
  version "0.12.1"
  sha256 "d26a1623fe231fe4711ff7a5544d7f7c1c27cd9056e3678efa0168653c1074c9"

  url "https://github.com/hyperb1iss/hypercolor/releases/download/v#{version}/Hypercolor-#{version}-arm64.dmg",
      verified: "github.com/hyperb1iss/hypercolor/"
  name "Hypercolor"
  desc "Open-source RGB lighting orchestration"
  homepage "https://github.com/hyperb1iss/hypercolor"

  # Apple silicon only; Homebrew refuses the cask on Intel Macs.
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Hypercolor.app"

  preflight do
    if MacOS.version < Version.new("15.2")
      raise ::Cask::CaskError, "Hypercolor requires macOS 15.2 or newer."
    end
  end

  zap trash: [
    "~/Library/Application Support/hypercolor",
    "~/Library/Caches/hypercolor",
    "~/Library/Logs/Hypercolor",
    "~/Library/LaunchAgents/Hypercolor.plist",
  ]
end
