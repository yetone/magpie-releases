cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6549"
  sha256 arm:   "f98950b8fe3ea2ec1b9a3f9a6147b3c4c74a573d63833baf2aa86185a93a46ce",
         intel: "8c94f4f1c43358e51d23301c4c54c03fe5bf12d4aea24cfb687e73080a8c2cd9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
