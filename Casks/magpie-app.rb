cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6589"
  sha256 arm:   "560440642f13a6fb67654099219c5cd7a745b38a630fa5a45d1e2894547602bf",
         intel: "02ec52ad63a386d4c298aa8b864f45db40ae3319106ee3b59aee85fcf282d3a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
