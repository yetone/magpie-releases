cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7381"
  sha256 arm:   "058f8fc088a6d273e3f9f87e756ba761afffd42271b416ac7d7bcd597c3f0bac",
         intel: "53c249ed8ede9f1af817d30291bfc2b76949d7c9b1d15af3c1681a0ed15a7d29"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
