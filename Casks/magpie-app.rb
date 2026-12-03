cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5497"
  sha256 arm:   "bc127cc995b38a4c3995010a2731b32712e8c3cd5a32952d8db73f2e6f04cedd",
         intel: "4605299184aedcd1d30e65ef5c73d43e8bcd9176a39a3b650a8001cadeefca7f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
