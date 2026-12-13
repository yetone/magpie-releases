cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6376"
  sha256 arm:   "a318a5893d78133036f3b1b63c03cdedf2a58d6d0208a1213bf9cf0782f6e87d",
         intel: "738dcdfeafc8982454b996c4f0ee6b18a1bc1118a93a9384dcd78e1d52c76274"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
