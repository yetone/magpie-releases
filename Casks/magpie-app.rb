cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6450"
  sha256 arm:   "c70db2d4ec5dcd41f7d7ba70370ff988d540d552894ecff1b25ccf01ceaba27a",
         intel: "b02a992ee811762eaecc4ddf2f6814598676f7a70a1f389d9a00bf9aa025491d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
