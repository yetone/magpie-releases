cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6382"
  sha256 arm:   "c5f42deda9e27c94bda1d5086c656a0ab407ab12abcc953dee7cab836bd65caf",
         intel: "b4d651e350e6e8dbaa608ef40326f1a1da2769968e67eff1fe381de1c286b642"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
