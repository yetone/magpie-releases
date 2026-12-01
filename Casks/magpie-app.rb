cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5263"
  sha256 arm:   "defdd655cf073dbb2a1489e93dd67bfa3721efb8e1ffb150917d4241c637c6e0",
         intel: "ef570728e3ee6e0ec8fa050757eb83936c3168617572ee548a723cc92a8440ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
