cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7550"
  sha256 arm:   "3893610e2a499a724190852a64e74b54be12fe97156aad350fc6305be9ead737",
         intel: "54566a152f8acb5e7ddf410dc9b3d4e8d2da0b0b71bbcde4756782cc9ebad854"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
