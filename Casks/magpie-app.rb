cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5977"
  sha256 arm:   "c189cadfe8a117ca5137c50c21a573427113d9e1fcab4a1b663cca2086ab2c71",
         intel: "fc2c405131fcd826a250a23a090b8d9b43701588ab529edbd11ecd489fe48b80"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
