cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7180"
  sha256 arm:   "e7c77399ad564edd50932281a485d5f88a8b275c4ff1491b752bd5712d87f8b8",
         intel: "460a479fdd3cdbbf4e305a59aedeb470396bf9503de9a731340eb6506239f0bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
