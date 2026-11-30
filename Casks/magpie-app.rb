cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5151"
  sha256 arm:   "ed94dda99d9352f505284e62fa09459a9e5393020575a61e91aa1c3669b49e0f",
         intel: "10223bc1b94955f5f3a59ce9fa51561d470baceec445cf25fcedc8ababbde17d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
