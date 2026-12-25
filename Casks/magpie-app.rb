cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7619"
  sha256 arm:   "8f4f3ddcff7214c29b5df4970ce8a1a463462febe7459cd66a33387094afb6a1",
         intel: "a1c8424b5124567742f93fa9b63435d67960c7c4ef8b4b0d1647a759e0070402"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
