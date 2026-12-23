cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7294"
  sha256 arm:   "eae6e3cc768ae77f85e4ab68a6dc008dc600adf4e598a9010f68edeb7c3fbcee",
         intel: "2c2fd3ffa3bc324a39df89b0e897e72a4b2a3af388422207c31ca46880e478a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
