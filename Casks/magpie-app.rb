cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7056"
  sha256 arm:   "cefb133085b5245dc4eeb68e77bdae0d41f17a2d4c65aebdf884e3656a549c41",
         intel: "562a488e06b965c5e0a69dd1fe7ac41c05fbdf896916f169985c721853904edd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
