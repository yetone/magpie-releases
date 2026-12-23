cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7250"
  sha256 arm:   "c480640751e4c9ef9183fa1eef475680fda01813eb9721ef235d521c9a1013fe",
         intel: "0cf7e59a12efbeb35610c3f8b0f117a97c66fff6be3e57edd5369cae71eb73b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
