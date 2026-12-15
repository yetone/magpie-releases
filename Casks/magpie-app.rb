cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6511"
  sha256 arm:   "e6e337c902f7b8a03ab4f980f589bf9c7791a0bcade94bc266865890e0ad5ec5",
         intel: "5d6e4c9b2c24e5926313a66b3a7fd06a1bb3b06319db20c7dd9a6fd2a7b1520c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
