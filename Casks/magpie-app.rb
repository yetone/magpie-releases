cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7151"
  sha256 arm:   "adb2686b91b02d150ac2e96ac6d65ad35b57d526ece425aa0556d2cd3b56f5a5",
         intel: "ea8997921ece554088e523b57b532b76a8a18f27acef0afbd347039e9d8793a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
