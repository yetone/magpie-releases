cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7199"
  sha256 arm:   "885823560534f4f684a45cd7169bfb777afe8aafbe9e59956d6b123de2681942",
         intel: "ea48645d37e877a542ba89e15ae6e6b18cc13bde7a176de2d9b8003edbd8ebe9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
