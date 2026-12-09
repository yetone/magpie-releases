cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5983"
  sha256 arm:   "b51b560bd623008e6a9741aa2d58ab073ae89c93007a6c2d869bf02dd555e966",
         intel: "51ff11c2358986004e63231dd9957cb11ad829ff254112925afbb295d9b099e9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
