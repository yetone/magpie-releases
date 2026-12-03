cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5509"
  sha256 arm:   "f0ea7299e1669ce0842746afdd0ebee4860e1077ddd61f6ad199e2b2bb4ef754",
         intel: "e831782b2e8a2e3de4e4f585b66dfb74e224297f42ffdf30c33407e1914e3262"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
