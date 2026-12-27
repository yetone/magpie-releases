cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7836"
  sha256 arm:   "7f85c1210a3f5008ccf2dd70729ca4609e25a5601f71a768861868e5d3fbb4c5",
         intel: "8bd078728d76ed39fa508623286db16f61f49387572462a184d0d316ed3ceb72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
