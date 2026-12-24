cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7502"
  sha256 arm:   "6aaad166101ed7ee49979f9916a7a5c7130907f1f89c278fd5d9af41bc8b0229",
         intel: "78d23bec869fb3242b0ad5c7b096ee2a3998ac74087faa66771778eaf953a94e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
