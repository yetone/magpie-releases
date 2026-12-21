cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7021"
  sha256 arm:   "25f9262c2dce078679789c7b1f9f5a810fdd7ac0e916362af69dc1ba606a5c9f",
         intel: "25885910085c7e3a2b65229d85300c73026fa2ecfb14fa3611af253519be0a63"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
