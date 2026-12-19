cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6787"
  sha256 arm:   "562c14a07c8ee086ab2a00d32182306219e3ed43c0f76a45f20605158cf8aca0",
         intel: "52019e3b21d7cd1835d0f61b1d6cd23687b301df9f3cb41c07723d4d0856e4da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
