cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8078"
  sha256 arm:   "b44e845853b7f7a6b76f678f5e3ff3b16904d66679634c9d5526a5b064831d67",
         intel: "b8379f3ac201542b2b3faba48813968c85f5a3a0c0ab1c73281a43a9043e831f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
