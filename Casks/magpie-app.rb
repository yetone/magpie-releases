cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5291"
  sha256 arm:   "be68ad628e725621c99451a27dde721285b2c9cf7b1f282490d7f48f2775cc6a",
         intel: "a56b70d1b72cdcab087e3b935dc559adcfdbb7a484759d2c12414f5cd45b28fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
