cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6463"
  sha256 arm:   "7f5ccfe39477592d9f795569f1262471d9e6f5df84039ccda5ef8d028ee7a1f9",
         intel: "03bca3dc3ce6da27fc8ef7d650a1d07a8658f60b7fb0c59a87b7c0cda5615fe7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
