cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5555"
  sha256 arm:   "bf89ff27a554eab3c7136cc4fdfa183310a91c75ef6674efc8a1508207ee2675",
         intel: "940b4f7dda046f8a0755685e259d0388d59781ba31f5fdca0a9cf3279eb416be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
