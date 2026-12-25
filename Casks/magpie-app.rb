cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7564"
  sha256 arm:   "698b27a5b26eafd5387232236e045fbf969c597cd03e1a4f79763a56541bedb2",
         intel: "764929a0365c09dbcd8bf88b70865abd85ab64b31efab8be5acb55feec4e6a47"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
