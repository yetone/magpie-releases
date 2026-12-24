cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7493"
  sha256 arm:   "828f58407620f31790b5da83b0f92337d499ba23f7e79b8a2bc383902806fd71",
         intel: "95bb2f43d1ba926096d5413cc7bc2c07bb9a532263d4d71b1739b084fedf5bc8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
