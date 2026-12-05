cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5755"
  sha256 arm:   "f7963cf2c6271cd64aaa3d1312f399ba633c12558444e2a98d6e92c04d017c65",
         intel: "7454102304ad24b7d5b5f234e1d1264df66649c08f8dd0fccf62505522fb86f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
