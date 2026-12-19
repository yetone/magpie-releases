cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6821"
  sha256 arm:   "71f2c588fc839866f54c281ecb068a2f4335b4666a6af608c1cc17fe0c39e4ec",
         intel: "1da3a3d597be4224781c8b9840c5ed1f9f5050fb03563b7861d15c28f5a8f046"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
