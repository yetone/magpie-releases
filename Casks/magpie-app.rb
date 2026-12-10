cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6112"
  sha256 arm:   "1e9bf7118d99abd6dd974f58705b53890b7c12f5afc38fda9005a476a36f5ae9",
         intel: "1a2a1be3e3b95c4c59ac867af910f8c49f13ca8338879be0b6fd01f8e57a7b2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
