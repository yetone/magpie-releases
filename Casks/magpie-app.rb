cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7878"
  sha256 arm:   "f9b414dcd6c580f6ab4e1e8842747bf43a799d7f24e2dc11c36658dfef608378",
         intel: "79ca26193399fb0295ed3b4ddfbdbefc28c3316e4ef1a9b5784e63d2df5bc4d0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
