cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5863"
  sha256 arm:   "7e215cbd99b3ebaa247e65ad113d1d74d329974f23f1f7c4215a334a431a220d",
         intel: "c4e42335f5c475d4ebef9d87e0e92b0f60b251075a4592271ef5c2acbfaaff78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
