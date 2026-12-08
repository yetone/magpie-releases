cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5958"
  sha256 arm:   "2bb469ea1009da0f602f9e3bb3c319d2c78b2287e8df99f4371884096e355c3e",
         intel: "44734da89c21ac0c215ba0e8e786bc5b4533587cf74c27d7dd40bf1a986db620"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
