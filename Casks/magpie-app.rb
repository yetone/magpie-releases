cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5427"
  sha256 arm:   "a334c85c14929bc1bc84b8624c8550f14a094fa32b0a4563ec492da9f98a0064",
         intel: "8466f6cb0863df91254d05f425385f0bf77a3e827995dc5332004f4f9206af69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
