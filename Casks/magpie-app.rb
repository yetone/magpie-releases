cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6488"
  sha256 arm:   "ddb5222c5c3ce337f0b2ed8a3239b37f1299b62b688ab9354e2ced863064cd91",
         intel: "bbe6d280fa01e9159d9cd6b25e37e99db6413ad4217f227ff3041f2ae29bfc33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
