cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6244"
  sha256 arm:   "44c1b73c55a1cc07fbfce00d2d2ce3ee9d3a425bc557e1bb8c026990fb86a9f5",
         intel: "c45d2506062d15c41547562966da99f5823d759ea3c72528ad4c1fde8e6d6d61"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
