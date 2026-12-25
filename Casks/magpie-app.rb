cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7634"
  sha256 arm:   "070d2fda3b17326a1c7fbeedcab3b2bdce97e57dc4618003272318a9f1537bed",
         intel: "97c6c0d12956f51b98e56b72a48d81c28fa1731d55a27a252c194f2708e64082"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
