cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6556"
  sha256 arm:   "528d021b3b0bacc67bca5f791de14d18d4bd11e5a69d0e00a854a72804e88129",
         intel: "5f030baef7a5667b8bf96a1482ea1e653a78f265ec64d51009bfaa9515947489"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
