cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6133"
  sha256 arm:   "1c77eec9dfb4f8546be68cc083cb82b65243c8d2268d8362496436f903a1c686",
         intel: "9807f5bc92c7ae008982fb709a3e20560a0412ae2f38da83bb9d6f46d34e0054"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
