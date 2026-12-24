cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7478"
  sha256 arm:   "6232661e09b73832230881cd11735e309eadca0170c67350d356aae2f14708c5",
         intel: "5e832bdba6f7bcbcb72bf411f795e252c6f68b4b22dd7f9bb89b5b73610f001b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
