cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5874"
  sha256 arm:   "bdce1d7b12be45707a3b7c0da5c94a4fafe1b5ae1af01e46c0cd0c52e628edc6",
         intel: "08b81e024a469474fb72f6a3c411b3cb4a6f557b8f0b31fd6f30ba63e4769fc5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
