cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8000"
  sha256 arm:   "087086f3dd75ee6118a9cf2ec401c273df48ffca5101a2f1c33dfd9b7013adb5",
         intel: "ba00213251b4f88ec9ffe4f525342ca0ac9bf6da683d0668f1072c3e4e30204e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
