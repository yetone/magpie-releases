cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8002"
  sha256 arm:   "1d747e13e3449f1f8163a8bf4dfb992184cde28d5974e3bc0c9b8c0a4a35cd0b",
         intel: "249094326acabbad583e9d174199f10b7a5d546a310046b0a96eeaf0ae2674f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
