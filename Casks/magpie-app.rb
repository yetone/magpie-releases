cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7992"
  sha256 arm:   "a1790fb20359058e794cf674059fc344474718f34e8cbb27a09793fd7bf6cca2",
         intel: "cf2db24f6728b7f4b048e80313050390c170efe6d70331119ae6ad261329063a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
