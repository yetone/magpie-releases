cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6999"
  sha256 arm:   "83036675b5ac7bea7da1891657e68d46e62ee2fa2824165e3e5b236c9cbd8d9c",
         intel: "d75fbfee7ede1403496d9743cf28806517173d2950559536fe40d75c3bbeefbb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
