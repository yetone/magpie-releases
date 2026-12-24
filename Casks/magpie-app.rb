cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7413"
  sha256 arm:   "a970cd1febd6763d9e7d22ed391d20e3a29c259827c2af14cbd3c4546fe6f404",
         intel: "2d40c5d09e9bf6834eb961266924235803de7c3c97c5c7844493401bebbe1b26"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
