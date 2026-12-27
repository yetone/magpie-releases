cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7853"
  sha256 arm:   "ad381222fe75c130856fe2a531c7c8e63dd96e970c7670a611f51ab29088b966",
         intel: "b6f12e4002e8353c7e9ae3958bbb75ab5b0abd5a9290cd00800b323b8e554ce6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
