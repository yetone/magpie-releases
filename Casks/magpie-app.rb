cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7209"
  sha256 arm:   "e0ac572e0fcf043ae9361127675698eec295787c1c9751b9b935624ffad8666e",
         intel: "de701526c5c23a88ce5f5f8012581fe515e16190b2b77404f808da131c3b7a89"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
