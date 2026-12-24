cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7324"
  sha256 arm:   "32cefc30495900d61f71f2d520d9dde0afb15cedf6a5e6bfdbbc54a3eb10ba16",
         intel: "559736594232353ce5c02b101f7092eb6e65ec18dd2ff21129f5e1e25174da74"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
