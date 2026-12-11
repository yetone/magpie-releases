cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6245"
  sha256 arm:   "8fd0728b5c707ee1d80f0ac7958f1147faf6275657a4309cd7af8f2527685089",
         intel: "676967d90b339af48f20ca716d215c1c8a581641a01ba5c612244100fa0f03e7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
