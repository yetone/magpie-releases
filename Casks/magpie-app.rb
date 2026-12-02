cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5414"
  sha256 arm:   "df5b684784af3a9098c87691f4ad0ee384958918f6c72e6dff8d1e5202ca3022",
         intel: "bd85dafbe9b99a9b51c34007d70c2467c37b24c89ea4bf81511a668357c16a81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
