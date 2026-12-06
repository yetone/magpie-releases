cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5852"
  sha256 arm:   "6db32e4eb26174ce6b97aaefc4a22563222902ac991162c431a25a4591f95633",
         intel: "8ed70594302f4cd86c0a0ad43b90adf75ab553c63fc9c74f0383a608ffa61b3d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
