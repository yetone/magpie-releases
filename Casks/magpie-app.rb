cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7489"
  sha256 arm:   "12f3477b3db5e3452e0eb485d4cd499d67673c11fe293b3e5e61831380926623",
         intel: "cc9fcb3a7958faf4ec202c4dfce55767cb879f0fc28d655701edb7215972bdf5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
