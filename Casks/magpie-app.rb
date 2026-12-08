cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5923"
  sha256 arm:   "1ff43576d8c173d8f24da626214957ffd60df2cd7d861de692d4cdd1cea6405a",
         intel: "b57fc2286044986d86778b4c62bc9a6631fdc0e90ef6e645ff3f04ec33dcb69a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
