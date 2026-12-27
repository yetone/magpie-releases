cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7869"
  sha256 arm:   "3f4dc3db746df8733540e76c51bb9867d5fc8f6c2689ba7c01c458a01a30879b",
         intel: "01faa79c3f92626b9950c3ba78a767e7378a5f36b2fb9f6664ef04a0f66fa90e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
