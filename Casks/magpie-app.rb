cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7530"
  sha256 arm:   "7c93e1b72e31a55be255b86c44e56f551120b5066412f33afe17e27e9fd6b652",
         intel: "86dcba324154b954d79618cf13a4bc403013c5a13be335cd81afda4930002f2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
