cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5450"
  sha256 arm:   "92fd66c0507cdd954e0b7b6c032709df8cd9706a60ced673a3cee74eeaf57533",
         intel: "7456dffb667b0c2cee56159d8a211f6674c14a701c97fcf2b9efe7d79bba6803"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
