cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5159"
  sha256 arm:   "01d23d5ee097d22fda2a030c13e647d40b82861d576e54b61cf656604be5d404",
         intel: "d972223ddbae3e78a6c8f6c1f994eea47d85332cabebbee62271eeaf4ec85849"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
