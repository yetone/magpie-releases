cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7105"
  sha256 arm:   "f78dfe1ef5e3ef95d66e005674cb0f9107478cf53dc4e848f975d9bcf044fcd6",
         intel: "f813d54e8079459cb97c248b7f37698b14b4d16534ccc9ac255ecaf85a4c9cdc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
