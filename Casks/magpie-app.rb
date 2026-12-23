cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7127"
  sha256 arm:   "20fdbbbba51ffbf6ca35b325dbc13145e5b0a3aa66532a49f362397a9073e993",
         intel: "132649328ccbb51f9946de920d65b82ad5ae2a3b6963f3efca835ee1a5a1285d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
