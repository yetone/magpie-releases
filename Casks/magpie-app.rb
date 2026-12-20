cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6882"
  sha256 arm:   "12d346ad395967614e5aa943defca512ad4300436db3fde3e7e49098bba1298e",
         intel: "8fe40ffffc8c4fedeb45ce804aabefb75a8cf9b2bc861de636b6bd62f6eb5025"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
