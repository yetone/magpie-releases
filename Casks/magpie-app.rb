cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7179"
  sha256 arm:   "328c23714689547709894bdd58be20904e8fbd7f8bfc4cc9f997176ed5b570c0",
         intel: "baaf8c2f5b4caa7d1599402dae3eaa4f69ca11f6f9c23db21818ad9e5bc60d3d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
