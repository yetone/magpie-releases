cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6436"
  sha256 arm:   "960d2779e4b285f5ece2cc073e737b94d3be6a04be3ea38235e7b84194ceea49",
         intel: "7f98b84e87ace88f67d11a7719a3dceeac095d3ec3cd93f3d7b10e907cd6d451"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
