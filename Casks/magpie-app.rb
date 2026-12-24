cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7328"
  sha256 arm:   "8247f000fc7fe294a4af37e6b6e13ff16feaf411e44ec73a6f2650fca65e0e69",
         intel: "cc0eb1e4407f10c5cc7c4cc15e4c71873c081e05fd0f1a698f47b3b7c6d1e1e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
