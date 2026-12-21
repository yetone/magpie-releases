cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7032"
  sha256 arm:   "8a9b5e1764fcb42afbf0e570557c342a9b1860014f92d97170dd0a36ccb9f79a",
         intel: "f6694139b0ee70af38b595d04976990fb91c77919b1ea13cedf23eba6ce9b807"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
