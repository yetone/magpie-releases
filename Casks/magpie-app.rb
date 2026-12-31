cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8163"
  sha256 arm:   "baef0b56ca49b8d8bc0ba5b0d7c1a9dd0e1f9053ffc5ce617cacd764bfca3107",
         intel: "c1908aa8a0b72f043be8d1a42247b01c736034af5310487272d87dc9586e28d7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
