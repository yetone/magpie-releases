cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5940"
  sha256 arm:   "9194fd3836edabd7d5514f03df2a68332aeb8d02c5350d7f37cab8078205fcf2",
         intel: "7040004852fb651111aa86fb869951ea42cdce0572e311e72b281ec242b33dd7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
