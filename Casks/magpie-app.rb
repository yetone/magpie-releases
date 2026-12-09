cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6023"
  sha256 arm:   "11b1b7f64b89757ab1e53d684410b78181ac8d87b769ad4197fd20f2d93e4da3",
         intel: "d39aa0398e2d6582b575364d0ee99be6494df7173d7aa1e2484c4f6442e9c04f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
