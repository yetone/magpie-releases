cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6223"
  sha256 arm:   "88fa99259917d3827c69df5f2ca6f267c64f667fe0366f6a07d3f49e5fc0a0ff",
         intel: "7a91d41763802da8db3fa072e1778fcfa2e8b99124114a29584f838da8037b6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
