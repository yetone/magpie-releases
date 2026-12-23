cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7269"
  sha256 arm:   "cd2a28bdfa7306cff366684873b0b2e58a5bc1bd216170f6f2a4e12863d67071",
         intel: "4e82e2dca6882523c3905df62bd923bdbebed932ae4cb0eb34e5527f1ec27460"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
