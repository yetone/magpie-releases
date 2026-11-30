cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5165"
  sha256 arm:   "d91f8512c465a38512ecbb028a1dd7572ddf6200aad6b1d008a0919360a7001f",
         intel: "93725aa49fb5a91c183d1a7a376080a6f426c989945b2281674b443e99404c45"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
