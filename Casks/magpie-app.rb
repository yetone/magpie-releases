cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7109"
  sha256 arm:   "16aca9921ad1d54c2b977372e500e08d8c6e34b5ce043e12f234cb29fef97b9c",
         intel: "b775bfd11395902c09725c5f21312a3ece790307668920dc57c2255fdce926b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
