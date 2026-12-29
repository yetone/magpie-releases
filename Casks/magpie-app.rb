cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7988"
  sha256 arm:   "cc81d78a5f030566db95fbfcecc14f2f9953deafd2c52f9820ea1dbfad03c1d1",
         intel: "cccd829c434cb98e02dd42484cd67ada967f35937154d06da6cca5bdfa9b5feb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
