cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7445"
  sha256 arm:   "d566c04e2899e3e71186b3ae125a55677ab4c1be8bdc6463298076e6cc16b5e4",
         intel: "b90926944bc666ec09909de369dc83b0fabd0533643f26fe17e226d46b393c1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
