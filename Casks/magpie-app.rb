cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6510"
  sha256 arm:   "14315efc741f2e45b8ad24a4e2b2d96678934046a3bee5a357f7c31029ad618d",
         intel: "202c08c1cba87290a6cbb30910c9dbfc566b59eec9d7b6ef20c4d613a112a7c3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
