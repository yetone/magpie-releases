cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7254"
  sha256 arm:   "3a1ef07acb94938fbc9ac8533ff82d329cd7a9ae2767808debbf0a5c841f2bbc",
         intel: "da4651281ee49039b15f5328a1f2faead8cf237a361f7e387f2c3d8ad5b51c60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
