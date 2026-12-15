cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6580"
  sha256 arm:   "6dd4c6b7985a65aeae2df531ec9d1ec1ea5237c1e8a0af220151bb7dc5339fc0",
         intel: "114beb83db5bfd0f55762b7f5523a7721309694297c4353eb9b0912518e4275f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
