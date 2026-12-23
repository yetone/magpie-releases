cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7126"
  sha256 arm:   "39504dde3386869943db8d806aca5d37205f88019bd1572eb6699f709096da04",
         intel: "5cb9fe08fe0eeda90b90289e3817054f4c4392a4050e4c4286861b4814bf6ade"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
