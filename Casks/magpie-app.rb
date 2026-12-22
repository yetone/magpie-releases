cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7074"
  sha256 arm:   "83ba7064421f42fe64f50aee2e62f443a786bf898c902cea8233c7743097088b",
         intel: "336149230b00be98e8e739ec32cef3e124a28c53696f69845b7df99402c1e3f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
