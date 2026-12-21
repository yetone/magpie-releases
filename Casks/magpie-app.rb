cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7033"
  sha256 arm:   "2e8a27306f45b1dec8f9eb998d1cb9d304eaa639f26fa1401961876e0a42b9ac",
         intel: "4dd06f95e962ebdc97db9d9e9e667ae8e8587e20e8a119d877e89529f6fb6afd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
