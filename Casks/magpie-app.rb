cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5889"
  sha256 arm:   "c99984d6950ac1c7e6c6ccf222e66c79c227077fd60f7da2db1c6716d5af9011",
         intel: "77d1d6a86cb4f3efe255c77af8553262e49ebeee1cf9a4579d61ff1d4ded6000"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
