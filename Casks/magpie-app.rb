cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7342"
  sha256 arm:   "5c5c660f634c19569893c48a2289edf849ae93943693f5b9b4ae2c5a08040575",
         intel: "31c0d8e09af60cbd0ac68ae9381983515ceeacb12519a4444bcef161d608749a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
