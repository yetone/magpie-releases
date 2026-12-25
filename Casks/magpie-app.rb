cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7657"
  sha256 arm:   "3738dad16da8ebd466b722f850244e0883f7c27172079f506f87dd64a4f6ab92",
         intel: "533f91f258c6d755ad191708db2a02b032570d67999e87ac568e92af3b313377"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
