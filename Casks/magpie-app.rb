cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8060"
  sha256 arm:   "debbcf6687aa5b64f6eabbcfd97f4934a47e936acee6d1301425ff3e3425fc27",
         intel: "abc1bebba139136e4bb66c8b772eb4692a621621c4e5ea6474af6fd7f018cb62"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
