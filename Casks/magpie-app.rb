cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7590"
  sha256 arm:   "b97178f047f05232e3f775e2fa6bf41597c8c759970b18030ab9fd0e1b4bec1b",
         intel: "1c59b95bdc795383b1e1b1c93c546fa771725f18e33fd5ebb1bd7302dc9ce0fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
