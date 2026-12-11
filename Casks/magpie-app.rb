cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6242"
  sha256 arm:   "dab8854f7779589716d11bcc8ba39eaec05a4cbeb4ac1274b46b416feed56877",
         intel: "3b353eae714c3b90dad3c20398b9d20388dea6814eceef9559f091c57dec44b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
