cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6962"
  sha256 arm:   "11b4a446b549352ab3753fd9a14a6e6d953eb77aa27bb9fdb8f42feccf48d3d7",
         intel: "d0af4e46faf3c3d7c498bae443c88e9aa45be9d819c9f880e627b0318286b621"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
