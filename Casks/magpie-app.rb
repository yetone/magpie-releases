cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7997"
  sha256 arm:   "91be77027f115d0cd4d4326c2bef080ba6595263f8a5968f8b98bc08eb20d852",
         intel: "e43b3e84f85f423f5ad2fa3f98b8ae61af70f0a5e06fa9f448669badd2aeb1cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
