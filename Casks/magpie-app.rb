cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7917"
  sha256 arm:   "49befe0d8bad3bf3f8752f57302fd1dc48597bec2ec2457bf754366773ba6631",
         intel: "6d8d017fff23def211a1165f17ab1f51f6aa1cb7f6b1c56a9c6a6b61c439d2ae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
