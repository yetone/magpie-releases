cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6803"
  sha256 arm:   "bfae513e0f357d32eac9a62ad10fb4773e3e73d8e38ef18fc8d2ee4ea0a8b467",
         intel: "cf4a6391605563269c92252dc5b5b4e39760867dfe1c9fb4ed457212103e398d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
