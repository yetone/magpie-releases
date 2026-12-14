cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6483"
  sha256 arm:   "3e2fea6d6682ddeb541ce052f903f0ea7356e91aa6244645546fb500ba2242d8",
         intel: "ed0f489b715fd8c0ce22db60341d385d06f896dd4ee2516c74c2b73667c5b4cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
