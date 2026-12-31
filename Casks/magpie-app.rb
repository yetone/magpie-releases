cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8116"
  sha256 arm:   "6024c6864702bfe7aa26ec773e56b14b009728056e3b1b30b404a144ed2cea51",
         intel: "64822242b04d03050aa26dc71469fe3339c71b038e8830db14fa0d2743c127a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
