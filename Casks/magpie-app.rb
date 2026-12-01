cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5258"
  sha256 arm:   "530a8e79d02a4317f83541506d2cd1c11c5a938b767c9448b998adc9bd255cd1",
         intel: "b685f72af89680736526387b623e04f285a4cab96c666bca26d7fef43669d3e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
