cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7359"
  sha256 arm:   "977f05c450b8df88936546979d6d075c03be6032526260af7aa7c94c8184478f",
         intel: "5b656b9fec0b275ad2c0ce4169437987bcb99cb3337db899d3e977b80f3967a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
