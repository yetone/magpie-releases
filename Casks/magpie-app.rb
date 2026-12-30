cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8046"
  sha256 arm:   "234bf91db5718c891ecb940a77c531027fd30ce1683e67e31d0d0d6c679b297d",
         intel: "bc7f9ac769c97a8011636e452c89dba3338c1c7f1d3f10ac00e2ec2bd63dd7f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
