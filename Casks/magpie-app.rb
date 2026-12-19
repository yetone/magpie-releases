cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6728"
  sha256 arm:   "8b6a50a3dd35e8b67c4ff7a6e37c4c032500f8b144d8b9bc237ae227e7659330",
         intel: "a18dd3d2da76bde4be68399686e9c2d6ced4c83e38b656e2cbd690b3de0cdf11"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
