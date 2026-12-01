cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5256"
  sha256 arm:   "fed21bb2479d8b8de83b07df6736844e42c1f08cea9eea281879afa882ba0a2f",
         intel: "960a2dbe90f45f28992170879eca7507dcc2bbf714c7f597af482eea7f2d208d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
