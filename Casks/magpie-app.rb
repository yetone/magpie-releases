cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8037"
  sha256 arm:   "edef9571bccfc5275b327e40ec35c4510e0e31f813e6ddb609ec39f439dbd6fe",
         intel: "f832269876d4df3cb30a4878a355f42c4c02a7a1aaff98c76a8ed9cb572fc8d7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
