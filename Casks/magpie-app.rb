cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7379"
  sha256 arm:   "52baf6818adacebdf91bd8e241825459acfef1ca296777030bc0acaaab89e1fc",
         intel: "d9c132ffe5f9d3395f8ac772df8a26f7b5dad009f1de9d682e31ff3e027d528f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
