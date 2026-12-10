cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6087"
  sha256 arm:   "2e37549d617c72c6fdce78293c366c7a91492c6918a28bbb7f3acfb83235600a",
         intel: "6def04fc3484555d59d619dfc4537fc7549eeac2792ced953dcacb8a7411ad8d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
