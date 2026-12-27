cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7845"
  sha256 arm:   "5bc00ba4fd004dc41ae70f4f06cd7afea276cd51b99742058c169473b16330f1",
         intel: "1a82f44486a63fe70c988a9d278ea6ae15497ad817e283ea65742ba9e34eef25"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
