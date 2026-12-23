cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7145"
  sha256 arm:   "4aef57523a76898e462da26bd75f133cac9b165f76e3f19d444bc6279eceb0f4",
         intel: "e9f16aeaa52260831f0944116e7fc3a6b96ea45a178f7c90a48ae10ebcdd83b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
