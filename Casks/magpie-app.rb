cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5056"
  sha256 arm:   "30232c4aa4302e87acbb9e12d733815296cc3b62892bb99f1ede28020c477e94",
         intel: "2887d67c48950727863e5b43dc3ab68e3300e06c2c5f793ef9a9fc011d20a744"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
