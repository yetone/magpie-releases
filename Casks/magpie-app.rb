cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5541"
  sha256 arm:   "77050e682b0dc380984cc0d52e6703991b5fd3b584aa00910c080564e40d7443",
         intel: "355c154bad720d03cb49baa376cd93a6512182bd3b713250c6c054beaf4cb8a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
