cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6324"
  sha256 arm:   "2815ce78977ebe91c8f8dfecb13369f8290740fe93b01c4967a33cd2ea234cd3",
         intel: "cccd26b6531be77326644f9731300e65e8795eb2f3896a255ed249d2a282cbb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
