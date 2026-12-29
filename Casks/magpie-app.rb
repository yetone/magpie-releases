cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7943"
  sha256 arm:   "a8f3dd102a3308bf78e20be5e02f300736da7e3b08fb85d779804cb3fa289ba6",
         intel: "4c8bafc77f26836e5ef42c9dfe54c20b67a7b8487f286091dd4d913c308db111"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
