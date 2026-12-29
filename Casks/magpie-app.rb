cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7945"
  sha256 arm:   "9beca32edbb66d55be6aca3adbcf60d4dfe38c0e71ea97243eca021c288bf37c",
         intel: "e17071e6cc141fe9a6077df4833a16d30ef7d0366b9392dcde013079ed168244"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
