cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7132"
  sha256 arm:   "5a7742227fe308f6d37839c6e574325b4fcd0623552425868a8e7358ccaa2f1d",
         intel: "175a2c9603dcceeb666cc4d5fbd34ddd3c5bfe82f174a9ae6acbe16a3f1adc17"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
