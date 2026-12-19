cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6738"
  sha256 arm:   "d6f1620563a76008d0cec05dbd3445b7d20067e526806984ced4f44ab54f7d1d",
         intel: "a906510c2043cbbced9b007deb0cce7a3a25fe414c8f176d1ce61d30e1382ffa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
