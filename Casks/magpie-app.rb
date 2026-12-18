cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6676"
  sha256 arm:   "ba6ae0895884dff24e89b459d6b6cce5eeec5177376e3d8cc6cb20d9068579da",
         intel: "1edae674c78facf396cd1b35dc4a554accbd5e93ba26c02877cb863241531759"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
