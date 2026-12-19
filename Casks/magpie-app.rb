cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6722"
  sha256 arm:   "9b2b92efbe9479e15fd5e9c9755a7c66824e2ac4fba6d4af2411106d7cce2070",
         intel: "89e08a41e3f44249b5e83c63799ddb5bed0f409b5a9799e7f7719856edea1898"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
