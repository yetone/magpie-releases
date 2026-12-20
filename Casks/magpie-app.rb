cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6852"
  sha256 arm:   "49bed991e14f80e2debce563a81ccb91019b065f1371523eb6c93efa9ea9f3c4",
         intel: "5977f97bddb7bdc62bad462ce9fd746353a135ab91bf95b2617a2164e28f1c13"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
