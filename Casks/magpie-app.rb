cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7141"
  sha256 arm:   "7baf1a87c13fd253690e539e68baf30124dd3e28d7e58b883133e149e7740b66",
         intel: "f01fd4e4b6a509d945ee5c0d3a786dd88aab99393554b09bf63ad06f443b8b6b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
