cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7791"
  sha256 arm:   "68d0f479774403225bfd0b831dc26c5831811e04f5dabd621210f1b3aa0c6d5c",
         intel: "79303b5a4d72e22ed14a319626f4ba093598c1715b5f057004ea94911a19b076"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
