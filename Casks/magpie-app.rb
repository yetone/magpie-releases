cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5349"
  sha256 arm:   "2d535bcaa91a7452d8895daf92273aa147edebe82428a9b25a8fcfa822de5b73",
         intel: "5953eafbb934367a8aec7c0655bb291d300e51b25df47f6d4886ca979162e911"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
