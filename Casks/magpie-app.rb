cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5091"
  sha256 arm:   "2733a0001dde75641f33c94b6886ab5603f54d5cdb60df725720097707153e49",
         intel: "e7a47bc960cc8f97c4c706d3ab1771ebc3eb799ebf8f9e32ce4a6d6807d31a91"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
