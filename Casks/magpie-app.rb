cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7507"
  sha256 arm:   "8164bb50ae1a0b301eb4cad1d25742459e9ac79a98c99258c5c6efd273a38402",
         intel: "aa8907f67981886639e24cfe51e68c2ceceba83317499538590db63474af3885"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
