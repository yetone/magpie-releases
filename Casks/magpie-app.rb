cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7546"
  sha256 arm:   "1941ab470d216080f27fee81cd988d6bc10f20acbaf44be23a93235bc473db4f",
         intel: "6ef0dcaabaea262e317bb039223555dd0096607371c08b173bdc298a99aa224b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
