cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6653"
  sha256 arm:   "b29dfd91f314b9260c25e08b76f2a4e5119a3049ef65d323995f2b6dc25ace18",
         intel: "f822ee1a7000dc835bd9e3cffaf97bba0ed3aaf7c7456bc1e5ede60d578d9f17"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
