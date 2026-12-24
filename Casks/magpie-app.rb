cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7425"
  sha256 arm:   "89358da1737ea3c6a7dace77e09c1bcf0748df3653e3e7e113e733b3fc22c9c6",
         intel: "7f2e07c0009a67bdd65a569e2501e55ab22c5f2966e5d539981430842345aa98"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
