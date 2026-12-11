cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6220"
  sha256 arm:   "d5e954599469d2d80716973325a25d9ae6400182c08c926d4f811599ca1c6f7c",
         intel: "d9a0dc15ef9c8831deaf4e39da58f058028a5b803ae7dca8471d2c800b961134"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
