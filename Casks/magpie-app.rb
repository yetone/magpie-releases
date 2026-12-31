cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8096"
  sha256 arm:   "29e5d7d9b976daa487d1bb3af7ad65fd42e466b965fb046dfb7e890a32314ab4",
         intel: "0bc294f965d65a91b52d3678509447d053a440d392835a9d80425463bd0a2072"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
