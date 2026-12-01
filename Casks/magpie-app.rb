cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5244"
  sha256 arm:   "c2d7353e071001130f86b621f03f3425e9dac2e00b41e1e3abfed36516e28728",
         intel: "d4b8d506ba79ef701fe26f81336480e00323dce0b438adc7284bf2b8f6512ca8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
