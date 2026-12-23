cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7150"
  sha256 arm:   "3beae5dc02861ad558347159390f54ddc72342ca0da3d58b4bcaf2c36b2d4f9a",
         intel: "6ddb396c993ccaf5daf9622ef855c1caa0f3ff113d975e7d4af6bab030da456b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
