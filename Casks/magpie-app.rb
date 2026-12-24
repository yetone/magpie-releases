cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7345"
  sha256 arm:   "0914182155ab243a9db8dc9d5b6962b51b0508534de8417afcc96f9219c9964a",
         intel: "2cf8c69efa8c4c5c10372e7eb6c66b81bd7b783d4ca5f91dfcd3979996adaa38"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
