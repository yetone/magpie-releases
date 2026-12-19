cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6844"
  sha256 arm:   "bbcb9eb3968f9ba58b0be960d13b760c7f258c69aebd232242c5250c0e3f51e8",
         intel: "bf1b967a0fb12fd1c864ed8c5f5a959d7ab27d69268d78a9d423d89d53151a04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
