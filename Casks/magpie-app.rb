cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6975"
  sha256 arm:   "71c93a8ce24941e2eac1ab4a5739b2f5801801d096995683ddfe531847edc213",
         intel: "db2222c0e0e250580b571cead1af3eaf1215b1dfcd041a525b2f28cf0613cbf4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
