cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7140"
  sha256 arm:   "a359b4827f502a9a0c8898d88f5638f2b25a324220dc52265e498e09733e092b",
         intel: "ced86d75097db04b5830c5669bec3c53fb18a32be41f868657fa8248da75b5a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
