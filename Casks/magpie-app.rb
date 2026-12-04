cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5686"
  sha256 arm:   "7bef9754cd2be6dbe9f2a118f10c42f11a8b27ba1646523f95327f9dc3676815",
         intel: "e05b2c8794ef0778dd63da2c4de8cedba892c07d6a73c1c4c09d45a0b4889ef5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
