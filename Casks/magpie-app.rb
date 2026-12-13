cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6347"
  sha256 arm:   "287d4aa13c3d5c232f905eeb5ad99bb43d2ad9e4da1e6adcb2674a8912953abb",
         intel: "cd0b7dd266472f7339367fb90304058af77f06050f6a948eb8f0019e71284cc0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
