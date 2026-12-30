cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8077"
  sha256 arm:   "2001dbafa54f6c9a968a3524b8cf75d6654cdfd34d2a146e564611bf34fe6ae4",
         intel: "27d4b0be801d33d53b80e99acefbe13c8c1bf43f008b88be4ae9ac85894bd92d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
