cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7124"
  sha256 arm:   "62539418d607173fd0a154b59ec91c4c39799869c1628ba883b5ac23f5bcc2ca",
         intel: "e02886d4ba6da93f7834172bdf6e797024d7dd17d9c5a9a5f43b792ba47a8d22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
