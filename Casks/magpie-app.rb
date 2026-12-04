cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5663"
  sha256 arm:   "1d002883ebb6a2b6b395ecac650000ccba20c1238b4cb02a57e0d0184ae764fa",
         intel: "75cb7b1b9e1e8073eb6b671892cad2c6e7c3e0f965b2978b4e1a4deca65b6611"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
