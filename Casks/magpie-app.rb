cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6686"
  sha256 arm:   "65e733e3ff9a88e08b88124dd0319de534c231c21cafe8dd63c9c7d744519648",
         intel: "7f90479c65d428498247a39c17887b80554e8d0d1ffb554cd05587811e4983e9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
