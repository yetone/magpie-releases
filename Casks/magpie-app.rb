cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6240"
  sha256 arm:   "cc606e2821971ceaa54e24922a52ed19043d56aa9ef2ff65dc6003bc471a026e",
         intel: "1da3f167488354858f897f3538d563d69bbd91fb59351efce4af4ecd39ae03e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
