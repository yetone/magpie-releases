cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6164"
  sha256 arm:   "16d017b6bc49c7957d6c8860a9cb3f7aa0696bb80186a9fd64579e4bfe7f6967",
         intel: "6a8e882d17f297473d8fda829a79704eb0af200447ff60b710b50bb884fe8751"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
