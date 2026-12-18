cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6709"
  sha256 arm:   "896633e9b0211f08de0dd78e2593e8ce0609d28ce767ddd5d27f780a7e63e0b2",
         intel: "500762e8db6891f2da89300b7eb23ce4bd3ebf5bfb000501e53494aa5ef65bb8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
