cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6255"
  sha256 arm:   "166c6b5fe2ca39a22dcad628c438ada29c991a9be37387671b40223c3ec64901",
         intel: "02e970a2281434df79c476bc8b0c380c3fb6801cdfdb005c36d52ee8d83c6cbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
