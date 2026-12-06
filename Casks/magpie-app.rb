cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5805"
  sha256 arm:   "6b8cb40a8982fcda0db2a8cc3b9e1a45783f72110e0d8de76010dc4a8b0ef522",
         intel: "71e22c642d43bc44dca9fadd52fad7d6ab2c2f11c16d5afdc830a3027a187382"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
