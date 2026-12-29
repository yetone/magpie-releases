cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7964"
  sha256 arm:   "ac0237b650392012c04a26bb59b5d3e1cded1ee334ca5f90cf359f5631052947",
         intel: "c98a8a86b554e3f7b3b9ccda78683af2ae5ae4039e760ff1a940326d58d29b95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
