cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6379"
  sha256 arm:   "886a2e32429883ea7e75e7194eefdf5f4c71b15854e7ce0ba04eda9ab7a9e984",
         intel: "7761d81ec066b1b1473b6fd13576532720d51bdea90268fad1ffcc28c1f1301b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
