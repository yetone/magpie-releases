cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7744"
  sha256 arm:   "dd10af641f0905f1ee5fc4a7e3ed0f7576200cd871a9399b8922765088c162a9",
         intel: "719943163844557f32cb9127e5c2fc8f71b98d477bb0312fb46bde7310edac68"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
