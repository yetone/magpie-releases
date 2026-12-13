cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6369"
  sha256 arm:   "cf8565bb735fbb0dea01f13904feaa74fcbeb1aeead07c2346ac26ce097cad98",
         intel: "46f754e39c25ae9be43a8c9187a1e0887aac813ce3f5598412bccdffcaac1030"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
