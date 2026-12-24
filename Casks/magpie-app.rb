cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7499"
  sha256 arm:   "d95957e705c00d7180240567b0ab860746e168a7df0a51b79a0770a6037d5591",
         intel: "92085c7902b855c53d552f259a3ff32f7e4773ba1c4220a7efd2a51d7fad92a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
