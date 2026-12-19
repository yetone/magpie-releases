cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6816"
  sha256 arm:   "8d0a0a18ebe973a745832fcfc026289b657f7a49dcb83318f09b667792583033",
         intel: "f901f11285a4fe5ecbf6488e23e86b0677071b1bbf7f7e5ee74e73a5d6337d82"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
