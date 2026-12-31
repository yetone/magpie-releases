cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8172"
  sha256 arm:   "50b3939d694ff34270618c26ccf9ffefa574b1e557da193c5c6967241f44d501",
         intel: "297d3f9193644d43f5891a4921ef812bcba788e7fcd404aadf97ef8247e75d55"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
