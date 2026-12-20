cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6953"
  sha256 arm:   "555f94589e3407e664b26dfa0a627941660490eb418df4deccd7afd5881b3a06",
         intel: "dda1476efd67f7a455061500dcefa6f7f900548be4bf8dfe2af142bb27036e24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
