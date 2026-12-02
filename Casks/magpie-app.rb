cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5378"
  sha256 arm:   "393b652e738c73cbea33043dfef25425ebc5c78b7afdc80568e3c7f444595b34",
         intel: "f1e856c083bbd9bc5733a4ffcee750e282c6b5850414e9d4d2447e58ae919bfa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
