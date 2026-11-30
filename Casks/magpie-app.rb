cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5205"
  sha256 arm:   "74df45efb8dce2420bcea45b30977f4302a2cb202302a0f99f15b1d65a24c0f6",
         intel: "618be19772dba531436ee25cb5be37e82c16b7f8014353f05d8000695f4a27a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
