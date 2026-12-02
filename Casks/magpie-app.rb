cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5406"
  sha256 arm:   "741570ae79153075a918a6ebb9f270e7f6dc74bd6f0db20490628678ce463c1b",
         intel: "04942b68565b351c46b51deb1693514d152f134e7a5150a519e89c6b3bed888d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
