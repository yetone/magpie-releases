cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6568"
  sha256 arm:   "07018d208bce1d7c1ec9cab1ff755891b61897c619d2510f2827e2889004bc1b",
         intel: "bf8a7f2e6b03f2747a9f120e18b601784fb2045a9baa3da8d43a087baba94b3d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
