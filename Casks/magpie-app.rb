cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5464"
  sha256 arm:   "4ac43cba9d2a4b7bb49710562a3b674ad94fd769a2c9988afeda088d7bf3bd75",
         intel: "09e257bda56c9dc4edb5a6911ec56b816907f2e1430bb5593dd06f7697e04e61"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
