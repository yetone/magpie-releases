cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5425"
  sha256 arm:   "9d4b289e96bdb76165d425f8e067a84dc119b30005d3d771b3c443d1cb030d36",
         intel: "ab1f51267bbbf36350279a4245ec68e76e5b29faf13863785b99735d84dcc134"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
