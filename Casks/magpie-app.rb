cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6870"
  sha256 arm:   "35697f192150a5efcaec0f2987cb65772d1527da9a64ced341bd848b16148507",
         intel: "78ce76700afbfc9a5285b57433a5a282ac9a7dfcb9fb899bcd1d6f38489a30a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
