cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6063"
  sha256 arm:   "26f2a9e5708a03cac8fb308d8ae615dc0605445ef329b1db70f0a118af584ab4",
         intel: "a28f04bb3db303430f65bfbf6f9f8ebe9998858769fb40942fd67b166dc5d6fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
