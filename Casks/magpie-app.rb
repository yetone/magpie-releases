cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6791"
  sha256 arm:   "41b6353eab482d88885b42ea87628529499bd191bccbb8866031b82b1a5ede18",
         intel: "32a43f434ae098415bdf8ef8f1f534052bee226b8ce5122a6106fbaf5363524a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
