cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6469"
  sha256 arm:   "7dcfa640532fbe1727d3ecb57cdb40206b950b738a85d1d1f22c0ef66d4d5886",
         intel: "aa0361c0399f27dfff6b542edb65f3e9403e1e807f14e3448d87c5eecba5c820"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
