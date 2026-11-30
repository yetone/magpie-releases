cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5198"
  sha256 arm:   "95f2773b2578c734c7784f2d40c8c0e7326eb464f71eeadf329cfe2fd5060f23",
         intel: "10cc3e4ed36a626575a82d8e11013662b6eca52b4131cffa7bdcfc79b69d53ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
