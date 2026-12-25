cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7633"
  sha256 arm:   "15215e56c74328e612ec1fb03571bd5dc3a0e86c6b1112497d59fbcef267c16f",
         intel: "2e3088ef19a418dc996dceed4021fbe0a61cd04c4538bb3d1ae8954d79d98847"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
