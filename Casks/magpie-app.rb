cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5664"
  sha256 arm:   "93d06a51be3e307b2a7c3a5e2135b6f698dc47adb38aaeefeb4e99ea27c06ada",
         intel: "cdac30d37c6f94139356ae84425b52cb8ca268d1f0d2d648878db0fa44b02d61"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
