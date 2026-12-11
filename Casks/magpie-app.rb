cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6237"
  sha256 arm:   "2ed515ce0a32c9360f6a5984cfcea5a75315c405ba872445ccb89502209ca9ff",
         intel: "9d6aedf2072ca6a16c254787e05d2e02e37afc6d2d137d362bd214ee9b1caddb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
