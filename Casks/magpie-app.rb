cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5606"
  sha256 arm:   "4afb73c4e24f1a7b8bd7613f91d7d8708d45685f3344f2e576447104c4ed9a85",
         intel: "5ce1cbf70f583e04e30562e9734065bc0c64fe32049f97df75146a14d2bf1cd3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
