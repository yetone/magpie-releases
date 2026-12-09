cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6017"
  sha256 arm:   "6b4ec78c48c608271e0f2175d8d0cb3916a8f7ff1d6887a85f72aa77d5b3c6aa",
         intel: "78ecff835895781ad9aaa3ae93481c66aff171e1524852453c5ed3cda592a4a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
