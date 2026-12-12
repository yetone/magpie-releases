cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6325"
  sha256 arm:   "980e7c2e9b0f9e7abedb0297e06b27a63e6509ce4680339b128ae2094014377e",
         intel: "0155fb495ecf02c4f60b64eb10cc4379c99644ae41457fa9dbcda23a614bb1f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
