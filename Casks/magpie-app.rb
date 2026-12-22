cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7095"
  sha256 arm:   "5f956641cb29e2fe0dfee36c39b96f3174230b8e686a0617180d5fe17212a845",
         intel: "b1d8604860c5c501cdc9cf279414cc3f7acb85da4e1f1304c7364594b02590a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
