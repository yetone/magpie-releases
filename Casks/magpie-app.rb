cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5167"
  sha256 arm:   "45f87fd6c20418fa7b3306a44bcbd9de0f0bf5a355ebcf8860f3c728f9b37dda",
         intel: "ac5574a2209ce18c432e19b52ef993a27aac2a41ee5925cf0ae5320188d81f47"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
