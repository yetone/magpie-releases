cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6801"
  sha256 arm:   "0b0b1bec40556bbb3dbc70013be605b86330453c8ef379c7df46426801bb10c7",
         intel: "53a95a5867413c93c2c570f548875a624960d91fb1676a93929530214c03f290"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
