cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5452"
  sha256 arm:   "f489c520e72ca375ed87b72de5baa3c6ae1b5a74343ce7f651de6e00fb41a17a",
         intel: "e78b6ca60c807086f2b22cbdccbcd8af247e1b5892718206347013cce51ab065"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
