cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5645"
  sha256 arm:   "34446fb427cc4128d52d5c4b786ec9e616dfd254b65a369fd3559768a1d1a796",
         intel: "865a878b0109e2df14d6749962276202b2e326098453f72a96c8b8af15420263"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
