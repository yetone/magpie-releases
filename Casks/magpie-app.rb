cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5928"
  sha256 arm:   "0e32769877b4f16c3aae8de4c72f2da91c580eb41e033c784961bed481141577",
         intel: "cbd0c27d32f7f75123e4afdee2dce2eaf45476003226322624695a35ccce8a85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
