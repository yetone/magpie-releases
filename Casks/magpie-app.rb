cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5827"
  sha256 arm:   "fad0af4523a1a50926f2297c75f6384999cadd5227ab216662100487f466ef24",
         intel: "9521fd60b8ffaa952f6968a19750f57f8c9fdafe1c057300100594064a777922"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
