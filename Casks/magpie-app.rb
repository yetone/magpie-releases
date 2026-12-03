cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5544"
  sha256 arm:   "c5e941f55d886d498922febe1331318d125ea8d991b9cdd3d8ec753c0dca6b3f",
         intel: "c725da77a410bf2e43751bd2c8c783e133af3291f310917fe4046f64d3dd2042"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
