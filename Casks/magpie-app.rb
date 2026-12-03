cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5480"
  sha256 arm:   "2a431a6856dc0ccbef41e1fc737e3189a5c09ee823c8eb344ce27faefbc361ff",
         intel: "fbf5874f08ce016c746363a790abab7cc2a6785f6bc7959c0c099c3e8e67bd0a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
