cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7832"
  sha256 arm:   "fa33e8d53a570b9d1ba690268e94d6a0d7f03ae5f6aeb46c9cbab7ae0ccd8180",
         intel: "d1facf0fa83d975e71a8fdca06def4b32025934cca2d251340a125b6f196ec34"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
