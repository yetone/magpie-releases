cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7511"
  sha256 arm:   "71b050f84d30dfe2513e52e9074b4cc04164363ebcbd74acc345e3e9a124c2ba",
         intel: "6559627321700822f81a8617dbc2a0fc2512ec8f2bfecf8efcd101731755c4d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
