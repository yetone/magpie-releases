cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8169"
  sha256 arm:   "8ed534aed5bd1f3f67ef1afc8251786188547df6f8dd8598b23c1e4851b9a8a8",
         intel: "39f577de4925d38eb6f1fb78a71bf8fa3d9e9c18457a39f0167cfd9251afc560"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
