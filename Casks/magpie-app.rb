cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8083"
  sha256 arm:   "0c9a8d5197f4a5545bcd5b9c568259445367fe56977e01e8092b0d59f07c1ff4",
         intel: "c828bc9c8503a12f26f2489a235e69208080e02575945b85b86391ed56e7b3f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
