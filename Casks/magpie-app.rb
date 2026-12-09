cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5997"
  sha256 arm:   "92176153be3a18a94d97b07826f76450759726c7ab5d67842dd28bd60e5ef695",
         intel: "f814bc90630e1ef66e5becf588d0e6d7f52003015a39daf1f04b8f17d14fcd00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
