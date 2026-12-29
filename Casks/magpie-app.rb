cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7973"
  sha256 arm:   "c86b0e24393ac1768b030df8ad30e5dbb3995e096178b879a8967d528ffec068",
         intel: "c1b8c5119272a9b809d344a39da4ffdf8438d2218595669d1ccd2a7afd683c6d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
