cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5840"
  sha256 arm:   "0a35c113abcf8dd671746985cbcfdcb25eaf19955f169c4a49ea2922b73bde3a",
         intel: "b7cfd98709cbbf5e1c515d8dfa2a494eb14287492a8affbcd8fb8c3064b9ce03"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
