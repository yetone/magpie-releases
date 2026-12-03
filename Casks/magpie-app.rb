cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5520"
  sha256 arm:   "31afbb7618565026974f22e846a259421ec4db280034b910997fb88a6fc754b1",
         intel: "1f8d79dcd18a34a3bb2f5bdda9d16ef5f9bb4936703a79f5f49d6d1ad004bbe0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
