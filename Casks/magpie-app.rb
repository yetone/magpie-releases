cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5731"
  sha256 arm:   "f6ec60561bb11b7d544a4331f992660ba396f3c02c7eea7e741fcdc6a1ee9287",
         intel: "3a4bcbf842e27f0b5e99829bcde0c6de6f5ad860ba1ec81c480e72af9dbd02dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
