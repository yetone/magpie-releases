cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5728"
  sha256 arm:   "acf6cedd8582daf880d2a137ba8d12688b59d772e1b18f3ae2b9b3e42568cf48",
         intel: "fa493888a76d84ad43857f71eb83afc91e5f493a66faf09972c17898dadceb4d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
