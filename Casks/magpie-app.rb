cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7339"
  sha256 arm:   "eb0b53779e2aacfdb1736d64e61fcdfc1a4793152121ae504f5aef0ec1abdba9",
         intel: "a49798db4dba775e6036d9fe331ff8a4430ea92b080643f55dd0edae65569fa2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
