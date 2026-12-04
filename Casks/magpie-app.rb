cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5649"
  sha256 arm:   "0c581b998d8901c6c60b0b9e44b631cb112047cf36d1234af6e562a24ede1b9e",
         intel: "e779ba931f74c7c0b0c217c26f4dd742d0e2704dec80e8955b2f336031fce9b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
