cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7412"
  sha256 arm:   "f096d267ad917b52aba801b79678e1c409fc190e22ae553b5a876dc7f8a40b8f",
         intel: "1901e198f6dda1654b18745c87d176a2e06bc8db5c0db77f10786cbe3d1bd414"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
