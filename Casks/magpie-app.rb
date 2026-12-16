cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6621"
  sha256 arm:   "2dc4c169cbcc5cd0b7d81672f4e4e1e5ba83000f580dc5f1e43071de4e41edd2",
         intel: "cda4ecde3ec235dc5bdc644c35d86d81ac48fea8ee22c11298e8f872dfea99d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
