cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6696"
  sha256 arm:   "04b0d048f5242ca5f70f5966bd77313e75354a06c00d8fc0d6ae179b516aef65",
         intel: "c584216271cb0ff229b77e50ec2ba58f8c3039c2f60ed5b8e5de6e7ac30932e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
