cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5460"
  sha256 arm:   "46a2cb192b72b6a944c83384aca42823e3605f8e267c3f7c7cacb63e26012944",
         intel: "bf98a9ec6b5a8c76bcf20de704565fe7013f43ffd18ad7501f8232e07980c13c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
