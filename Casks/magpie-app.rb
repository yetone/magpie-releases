cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8029"
  sha256 arm:   "a4d307abbf13afed7fbe2da7f543248d655b90e11cf6f64b600cea53c5e96684",
         intel: "c2eb07bd6162c869f3c5defb89b8b5357d4e66c14827a8caf4ae6ef820f3df6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
