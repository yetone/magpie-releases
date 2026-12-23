cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7293"
  sha256 arm:   "f14a73976e118bd2d9cbbd8a8801daf73625bdfa7ff39c8358b268336f7cb2cb",
         intel: "d00d9440c28c7cb8fb11284d5343ae47def691777a264cec6de1ddbd5cbb297c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
