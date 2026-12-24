cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7495"
  sha256 arm:   "fa479511fd1f7a4573039fd3e96aeae68b7b27313a93036b9d093f303a0428b0",
         intel: "3f7fbcb1a20cb40214467ebe1a737204fd495f7dac8f795b1e0b102265d9c069"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
