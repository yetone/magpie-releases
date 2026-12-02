cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5329"
  sha256 arm:   "1d523b6e505607ecadfc735c05bdb917221b7b2aec15210308ba5c4bcc123c5c",
         intel: "eff13462cf784ed38480a5e4a24a0ff777499556f4cde78384ab03d5b0905301"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
