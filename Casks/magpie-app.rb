cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6437"
  sha256 arm:   "5baea90a8d14a4f36e4fbb2cac09c283db0a5539c9d3940de120515e24d50e3f",
         intel: "7efa4e84a04a3d1172688ce6e533b5b785259e18811a1c9960d1da121ce9ae40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
