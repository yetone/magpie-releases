cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6115"
  sha256 arm:   "528c961d730406b64d37a8e1e99680e3e7c2a84e294d22685343da2d3db29242",
         intel: "df0cdf19b972ba28574517b074a68a85c304ecf25d64def59b75cfb2c73db334"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
