cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7604"
  sha256 arm:   "493ac35d6fbe5fd116224d9fd4cc0dfaadefc242574ce53f25427298e3299169",
         intel: "ad16a7604267f3913cb0d07656e1f1b0135fc1a0b2f98c299a5c555c3428492d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
