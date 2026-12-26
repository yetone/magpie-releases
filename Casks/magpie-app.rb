cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7781"
  sha256 arm:   "bc439a5f0a6678669051b3e9d52e876cfc6dd9c4956e89810ac370465d0a53fe",
         intel: "e6c4a16ceb245034a656367e50db2ede37243ad83d066c950db7acd197bac12e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
