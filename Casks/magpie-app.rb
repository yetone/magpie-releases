cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5908"
  sha256 arm:   "7aaedda6eb10574e842d7e74bd0d77ce978dd0426be48be462fb584c36188e62",
         intel: "158f52ed29ab824610df60582e0734db808a85e39b56970e9dda3f5974116359"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
