cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6706"
  sha256 arm:   "daaab645adef5111c0efd44c900737f8d76fc194fdf570a8a4909e8402a527a7",
         intel: "6f79518e5867b4ab63892c9eb2c52729a69a8d26c68bdd70d1fe88f86f8dd6a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
