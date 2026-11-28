cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5055"
  sha256 arm:   "cb2bf6a7aef7e5325365df8ac245300e007eebf4547ef32605ddebf96d68ea3f",
         intel: "eaf4df5c4a1a44570036be69e265d3814ed2ec2b5185c4c963b88d8b5ab461a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
