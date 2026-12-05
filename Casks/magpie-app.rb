cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5751"
  sha256 arm:   "d1aa391c870db0ed86a02a91378fb629c43d38dc84a16a3444f638f8958383c5",
         intel: "679723413f3b70deccaab9e5d580b723563214e12863e134452529bc4d970f93"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
