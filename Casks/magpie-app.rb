cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7398"
  sha256 arm:   "b88929f79f2f8b21e1fc10ea2b4f5f1ae52b21a8a0c6635187771f9652f5f65b",
         intel: "eddcc4edef8535c54d7d4e8ed00fe054fb9b04315f402c3683919a131ca4a6f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
