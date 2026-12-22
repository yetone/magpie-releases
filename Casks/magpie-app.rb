cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7088"
  sha256 arm:   "a55aef91ba9d6bbd8a2ecf3da50922d8b2c73176d1e9ab96e7a33393a803a6c6",
         intel: "48d63eddbb9ef231cda6023267761123574c1dcd8afa19117af3ad3ae88bad07"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
