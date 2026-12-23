cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7205"
  sha256 arm:   "160bd6ee6cf6e75998204069bac4efe041780108f48aeff6ff55e0c76b4a4315",
         intel: "cbb8f117aea5e3bee5c979ef2b5bcd90c371ac00e299330bb90334a67bc186a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
