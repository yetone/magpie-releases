cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5947"
  sha256 arm:   "56766eec8b32c10bdf5201a259a59570ae5cd3b8169efaa66317c874f4098aba",
         intel: "bf278774c0033674e56ac2c9c20752202845b21eb302f31ac14e6bb4f30897a5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
