cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7989"
  sha256 arm:   "95d6802dc5e3a55cce370c268e4479950d50180a1bbb105a275acc09eba372d7",
         intel: "921a3bc4a9379b0aa912bce4c34de294b234ab8a1cefe982b924404567103d6e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
