cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6733"
  sha256 arm:   "22b925cebb100d2b04fbc1683e5df4b1aade5c35e29616ef73dc6294e8ca6726",
         intel: "0d278b2fb4dfff26d480fd97ae72dc9b530a1384359fed8c8a66d8f0d5b35849"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
