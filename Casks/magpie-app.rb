cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5398"
  sha256 arm:   "090a9db1c36b37e0e1c61bec2f9b06dd62cbf830ad06654340a53f92d9bdf9d0",
         intel: "c8dca473608f56d5509d1c9fd685202d4798783385a33f00f80dade31e5edd0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
