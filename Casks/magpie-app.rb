cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6566"
  sha256 arm:   "a3483c1179699fe13f90d1b0e4180f96cfa5d0960ebc8fbe74c93df4a22b43aa",
         intel: "6e42f95e9fa68486f72df7c22d0b8ac85f2b64b33ec93830c255f352d18a0077"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
