cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8092"
  sha256 arm:   "fba1ffac8bf9a94ebb646081f58ddd06b76e17c5da48138544ef0682395ffa2d",
         intel: "adcdaf7d15bf0f1dbab9653cd468a9fcc636c16cbdee5745a862c33dbda81c4f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
