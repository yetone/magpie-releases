cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7439"
  sha256 arm:   "ea1d6fd30d4cfb5a06f7dcb6bab5345a64f4e43f45354fa2a0cf73779b6f45ea",
         intel: "9d9008c5347bf6afb7b1188f2fb359c77a14f92c20956f25f6f321504cc1ebde"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
