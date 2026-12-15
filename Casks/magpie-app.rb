cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6507"
  sha256 arm:   "140a8154fef2c9c35e14de75fe8c8d6aceaa2599bbf072623e53b7aa26092ec8",
         intel: "f356a8e111754f7355d6d906c09aad0e42a95e359392583e6fc32bc039eb9695"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
