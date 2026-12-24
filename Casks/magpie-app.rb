cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7384"
  sha256 arm:   "8c4701e9262e0a39acc1ddf26b004c6b7df75d030c340d721d71ba1b2dab26ab",
         intel: "a2d5446790afc518fff6b51323354e527bbda6fb9de46943677cd0fb172ea102"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
