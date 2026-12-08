cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5931"
  sha256 arm:   "08cbc5e0c6c557a6146e5c064bcf3309cd444a4cc26b7b354fffabc2c9a6c25c",
         intel: "1592fc5577567720989d16c21a30edffdf6909a07f45bdb844180821e71ec2bf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
