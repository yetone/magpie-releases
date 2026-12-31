cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8126"
  sha256 arm:   "41bd7f373457768109b774879c6508d571b81e18cb6c2a083f217cf4fd5833aa",
         intel: "56f6a9750a4a330ff29b2a3a76e63786b7068aa4e69b297af838506be88b5447"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
