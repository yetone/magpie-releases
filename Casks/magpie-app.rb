cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5860"
  sha256 arm:   "8a627747ddfbe0899976b8006c3c0b158612915c3a8ab3a5614162100b2d2d9e",
         intel: "34cccd74b77f526d000957c0526ded2a6aa2edd48bc85ead97de6b60566bb9a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
